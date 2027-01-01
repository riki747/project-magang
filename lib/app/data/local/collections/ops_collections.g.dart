// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ops_collections.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetStockBatchLocalCollection on Isar {
  IsarCollection<StockBatchLocal> get stockBatchLocals => this.collection();
}

const StockBatchLocalSchema = CollectionSchema(
  name: r'StockBatchLocal',
  id: 3721845028082187403,
  properties: {
    r'grnId': PropertySchema(id: 0, name: r'grnId', type: IsarType.string),
    r'id': PropertySchema(id: 1, name: r'id', type: IsarType.string),
    r'productId': PropertySchema(
      id: 2,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyRemaining': PropertySchema(
      id: 3,
      name: r'qtyRemaining',
      type: IsarType.long,
    ),
    r'rackId': PropertySchema(id: 4, name: r'rackId', type: IsarType.string),
    r'receivedAt': PropertySchema(
      id: 5,
      name: r'receivedAt',
      type: IsarType.dateTime,
    ),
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
    r'warehouseId': PropertySchema(
      id: 8,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _stockBatchLocalEstimateSize,
  serialize: _stockBatchLocalSerialize,
  deserialize: _stockBatchLocalDeserialize,
  deserializeProp: _stockBatchLocalDeserializeProp,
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
  },
  links: {},
  embeddedSchemas: {},

  getId: _stockBatchLocalGetId,
  getLinks: _stockBatchLocalGetLinks,
  attach: _stockBatchLocalAttach,
  version: '3.4.1',
);

int _stockBatchLocalEstimateSize(
  StockBatchLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.grnId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.rackId.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _stockBatchLocalSerialize(
  StockBatchLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.grnId);
  writer.writeString(offsets[1], object.id);
  writer.writeString(offsets[2], object.productId);
  writer.writeLong(offsets[3], object.qtyRemaining);
  writer.writeString(offsets[4], object.rackId);
  writer.writeDateTime(offsets[5], object.receivedAt);
  writer.writeString(offsets[6], object.syncStatus);
  writer.writeDateTime(offsets[7], object.updatedAt);
  writer.writeString(offsets[8], object.warehouseId);
}

StockBatchLocal _stockBatchLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StockBatchLocal();
  object.grnId = reader.readStringOrNull(offsets[0]);
  object.id = reader.readString(offsets[1]);
  object.isarId = id;
  object.productId = reader.readString(offsets[2]);
  object.qtyRemaining = reader.readLong(offsets[3]);
  object.rackId = reader.readString(offsets[4]);
  object.receivedAt = reader.readDateTime(offsets[5]);
  object.syncStatus = reader.readString(offsets[6]);
  object.updatedAt = reader.readDateTime(offsets[7]);
  object.warehouseId = reader.readString(offsets[8]);
  return object;
}

P _stockBatchLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _stockBatchLocalGetId(StockBatchLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _stockBatchLocalGetLinks(StockBatchLocal object) {
  return [];
}

void _stockBatchLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  StockBatchLocal object,
) {
  object.isarId = id;
}

extension StockBatchLocalByIndex on IsarCollection<StockBatchLocal> {
  Future<StockBatchLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  StockBatchLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<StockBatchLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<StockBatchLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(StockBatchLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(StockBatchLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<StockBatchLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<StockBatchLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }
}

extension StockBatchLocalQueryWhereSort
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QWhere> {
  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension StockBatchLocalQueryWhere
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QWhereClause> {
  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
  productIdEqualTo(String productId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'productId', value: [productId]),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterWhereClause>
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

extension StockBatchLocalQueryFilter
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QFilterCondition> {
  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'grnId'),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'grnId'),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdEqualTo(String? value, {bool caseSensitive = true}) {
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdGreaterThan(
    String? value, {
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdLessThan(
    String? value, {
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdBetween(
    String? lower,
    String? upper, {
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'grnId', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  grnIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'grnId', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  qtyRemainingEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyRemaining', value: value),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  qtyRemainingGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyRemaining',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  qtyRemainingLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyRemaining',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  qtyRemainingBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyRemaining',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  rackIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rackId', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  rackIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'rackId', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  receivedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'receivedAt', value: value),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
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

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension StockBatchLocalQueryObject
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QFilterCondition> {}

extension StockBatchLocalQueryLinks
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QFilterCondition> {}

extension StockBatchLocalQuerySortBy
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QSortBy> {
  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> sortByGrnId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByGrnIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByQtyRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyRemaining', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByQtyRemainingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyRemaining', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> sortByRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByReceivedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByReceivedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension StockBatchLocalQuerySortThenBy
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QSortThenBy> {
  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> thenByGrnId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByGrnIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grnId', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByQtyRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyRemaining', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByQtyRemainingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyRemaining', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy> thenByRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByReceivedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByReceivedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'receivedAt', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension StockBatchLocalQueryWhereDistinct
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct> {
  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct> distinctByGrnId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'grnId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct>
  distinctByProductId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct>
  distinctByQtyRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtyRemaining');
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct> distinctByRackId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rackId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct>
  distinctByReceivedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'receivedAt');
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<StockBatchLocal, StockBatchLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension StockBatchLocalQueryProperty
    on QueryBuilder<StockBatchLocal, StockBatchLocal, QQueryProperty> {
  QueryBuilder<StockBatchLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<StockBatchLocal, String?, QQueryOperations> grnIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'grnId');
    });
  }

  QueryBuilder<StockBatchLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<StockBatchLocal, String, QQueryOperations> productIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productId');
    });
  }

  QueryBuilder<StockBatchLocal, int, QQueryOperations> qtyRemainingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtyRemaining');
    });
  }

  QueryBuilder<StockBatchLocal, String, QQueryOperations> rackIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rackId');
    });
  }

  QueryBuilder<StockBatchLocal, DateTime, QQueryOperations>
  receivedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'receivedAt');
    });
  }

  QueryBuilder<StockBatchLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<StockBatchLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<StockBatchLocal, String, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetStockOpnameLocalCollection on Isar {
  IsarCollection<StockOpnameLocal> get stockOpnameLocals => this.collection();
}

const StockOpnameLocalSchema = CollectionSchema(
  name: r'StockOpnameLocal',
  id: 1720231548408704721,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'completedAt': PropertySchema(
      id: 1,
      name: r'completedAt',
      type: IsarType.dateTime,
    ),
    r'filterKategori': PropertySchema(
      id: 2,
      name: r'filterKategori',
      type: IsarType.string,
    ),
    r'filterMerek': PropertySchema(
      id: 3,
      name: r'filterMerek',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 4, name: r'id', type: IsarType.string),
    r'items': PropertySchema(
      id: 5,
      name: r'items',
      type: IsarType.objectList,

      target: r'OpnameItemEmbed',
    ),
    r'noOpname': PropertySchema(
      id: 6,
      name: r'noOpname',
      type: IsarType.string,
    ),
    r'officerId': PropertySchema(
      id: 7,
      name: r'officerId',
      type: IsarType.string,
    ),
    r'status': PropertySchema(id: 8, name: r'status', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 9,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tanggalOpname': PropertySchema(
      id: 10,
      name: r'tanggalOpname',
      type: IsarType.dateTime,
    ),
    r'totalItemDiperiksa': PropertySchema(
      id: 11,
      name: r'totalItemDiperiksa',
      type: IsarType.long,
    ),
    r'totalItemSurplus': PropertySchema(
      id: 12,
      name: r'totalItemSurplus',
      type: IsarType.long,
    ),
    r'totalItemSusut': PropertySchema(
      id: 13,
      name: r'totalItemSusut',
      type: IsarType.long,
    ),
    r'updatedAt': PropertySchema(
      id: 14,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 15,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _stockOpnameLocalEstimateSize,
  serialize: _stockOpnameLocalSerialize,
  deserialize: _stockOpnameLocalDeserialize,
  deserializeProp: _stockOpnameLocalDeserializeProp,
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
    r'noOpname': IndexSchema(
      id: -6292506186956955401,
      name: r'noOpname',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'noOpname',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {r'OpnameItemEmbed': OpnameItemEmbedSchema},

  getId: _stockOpnameLocalGetId,
  getLinks: _stockOpnameLocalGetLinks,
  attach: _stockOpnameLocalAttach,
  version: '3.4.1',
);

int _stockOpnameLocalEstimateSize(
  StockOpnameLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.filterKategori.length * 3;
  bytesCount += 3 + object.filterMerek.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.items.length * 3;
  {
    final offsets = allOffsets[OpnameItemEmbed]!;
    for (var i = 0; i < object.items.length; i++) {
      final value = object.items[i];
      bytesCount += OpnameItemEmbedSchema.estimateSize(
        value,
        offsets,
        allOffsets,
      );
    }
  }
  bytesCount += 3 + object.noOpname.length * 3;
  {
    final value = object.officerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _stockOpnameLocalSerialize(
  StockOpnameLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeDateTime(offsets[1], object.completedAt);
  writer.writeString(offsets[2], object.filterKategori);
  writer.writeString(offsets[3], object.filterMerek);
  writer.writeString(offsets[4], object.id);
  writer.writeObjectList<OpnameItemEmbed>(
    offsets[5],
    allOffsets,
    OpnameItemEmbedSchema.serialize,
    object.items,
  );
  writer.writeString(offsets[6], object.noOpname);
  writer.writeString(offsets[7], object.officerId);
  writer.writeString(offsets[8], object.status);
  writer.writeString(offsets[9], object.syncStatus);
  writer.writeDateTime(offsets[10], object.tanggalOpname);
  writer.writeLong(offsets[11], object.totalItemDiperiksa);
  writer.writeLong(offsets[12], object.totalItemSurplus);
  writer.writeLong(offsets[13], object.totalItemSusut);
  writer.writeDateTime(offsets[14], object.updatedAt);
  writer.writeString(offsets[15], object.warehouseId);
}

StockOpnameLocal _stockOpnameLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StockOpnameLocal();
  object.catatan = reader.readString(offsets[0]);
  object.completedAt = reader.readDateTimeOrNull(offsets[1]);
  object.filterKategori = reader.readString(offsets[2]);
  object.filterMerek = reader.readString(offsets[3]);
  object.id = reader.readString(offsets[4]);
  object.isarId = id;
  object.items =
      reader.readObjectList<OpnameItemEmbed>(
        offsets[5],
        OpnameItemEmbedSchema.deserialize,
        allOffsets,
        OpnameItemEmbed(),
      ) ??
      [];
  object.noOpname = reader.readString(offsets[6]);
  object.officerId = reader.readStringOrNull(offsets[7]);
  object.status = reader.readString(offsets[8]);
  object.syncStatus = reader.readString(offsets[9]);
  object.tanggalOpname = reader.readDateTime(offsets[10]);
  object.totalItemDiperiksa = reader.readLong(offsets[11]);
  object.totalItemSurplus = reader.readLong(offsets[12]);
  object.totalItemSusut = reader.readLong(offsets[13]);
  object.updatedAt = reader.readDateTime(offsets[14]);
  object.warehouseId = reader.readString(offsets[15]);
  return object;
}

P _stockOpnameLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readObjectList<OpnameItemEmbed>(
                offset,
                OpnameItemEmbedSchema.deserialize,
                allOffsets,
                OpnameItemEmbed(),
              ) ??
              [])
          as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readDateTime(offset)) as P;
    case 11:
      return (reader.readLong(offset)) as P;
    case 12:
      return (reader.readLong(offset)) as P;
    case 13:
      return (reader.readLong(offset)) as P;
    case 14:
      return (reader.readDateTime(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _stockOpnameLocalGetId(StockOpnameLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _stockOpnameLocalGetLinks(StockOpnameLocal object) {
  return [];
}

void _stockOpnameLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  StockOpnameLocal object,
) {
  object.isarId = id;
}

extension StockOpnameLocalByIndex on IsarCollection<StockOpnameLocal> {
  Future<StockOpnameLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  StockOpnameLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<StockOpnameLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<StockOpnameLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(StockOpnameLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(StockOpnameLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<StockOpnameLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<StockOpnameLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<StockOpnameLocal?> getByNoOpname(String noOpname) {
    return getByIndex(r'noOpname', [noOpname]);
  }

  StockOpnameLocal? getByNoOpnameSync(String noOpname) {
    return getByIndexSync(r'noOpname', [noOpname]);
  }

  Future<bool> deleteByNoOpname(String noOpname) {
    return deleteByIndex(r'noOpname', [noOpname]);
  }

  bool deleteByNoOpnameSync(String noOpname) {
    return deleteByIndexSync(r'noOpname', [noOpname]);
  }

  Future<List<StockOpnameLocal?>> getAllByNoOpname(
    List<String> noOpnameValues,
  ) {
    final values = noOpnameValues.map((e) => [e]).toList();
    return getAllByIndex(r'noOpname', values);
  }

  List<StockOpnameLocal?> getAllByNoOpnameSync(List<String> noOpnameValues) {
    final values = noOpnameValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'noOpname', values);
  }

  Future<int> deleteAllByNoOpname(List<String> noOpnameValues) {
    final values = noOpnameValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'noOpname', values);
  }

  int deleteAllByNoOpnameSync(List<String> noOpnameValues) {
    final values = noOpnameValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'noOpname', values);
  }

  Future<Id> putByNoOpname(StockOpnameLocal object) {
    return putByIndex(r'noOpname', object);
  }

  Id putByNoOpnameSync(StockOpnameLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'noOpname', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByNoOpname(List<StockOpnameLocal> objects) {
    return putAllByIndex(r'noOpname', objects);
  }

  List<Id> putAllByNoOpnameSync(
    List<StockOpnameLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'noOpname', objects, saveLinks: saveLinks);
  }
}

extension StockOpnameLocalQueryWhereSort
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QWhere> {
  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension StockOpnameLocalQueryWhere
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QWhereClause> {
  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
  noOpnameEqualTo(String noOpname) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'noOpname', value: [noOpname]),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterWhereClause>
  noOpnameNotEqualTo(String noOpname) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noOpname',
                lower: [],
                upper: [noOpname],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noOpname',
                lower: [noOpname],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noOpname',
                lower: [noOpname],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noOpname',
                lower: [],
                upper: [noOpname],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension StockOpnameLocalQueryFilter
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QFilterCondition> {
  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  completedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'completedAt'),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  completedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'completedAt'),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  completedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'completedAt', value: value),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  completedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'completedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  completedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'completedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  completedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'completedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'filterKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'filterKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'filterKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'filterKategori',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'filterKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'filterKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'filterKategori',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'filterKategori',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'filterKategori', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterKategoriIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'filterKategori', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'filterMerek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'filterMerek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'filterMerek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'filterMerek',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'filterMerek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'filterMerek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'filterMerek',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'filterMerek',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'filterMerek', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  filterMerekIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'filterMerek', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  itemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, true, length, true);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  itemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, 0, true);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  itemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, false, 999999, true);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  itemsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, length, include);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  itemsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, include, 999999, true);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noOpname',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noOpname',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noOpname',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noOpname',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noOpname',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noOpname',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noOpname',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noOpname',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noOpname', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  noOpnameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noOpname', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  officerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  officerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  officerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  officerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  tanggalOpnameEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tanggalOpname', value: value),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  tanggalOpnameGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tanggalOpname',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  tanggalOpnameLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tanggalOpname',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  tanggalOpnameBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tanggalOpname',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemDiperiksaEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'totalItemDiperiksa', value: value),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemDiperiksaGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'totalItemDiperiksa',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemDiperiksaLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'totalItemDiperiksa',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemDiperiksaBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'totalItemDiperiksa',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSurplusEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'totalItemSurplus', value: value),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSurplusGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'totalItemSurplus',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSurplusLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'totalItemSurplus',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSurplusBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'totalItemSurplus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSusutEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'totalItemSusut', value: value),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSusutGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'totalItemSusut',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSusutLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'totalItemSusut',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  totalItemSusutBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'totalItemSusut',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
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

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension StockOpnameLocalQueryObject
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QFilterCondition> {
  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterFilterCondition>
  itemsElement(FilterQuery<OpnameItemEmbed> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'items');
    });
  }
}

extension StockOpnameLocalQueryLinks
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QFilterCondition> {}

extension StockOpnameLocalQuerySortBy
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QSortBy> {
  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByFilterKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterKategori', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByFilterKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterKategori', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByFilterMerek() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterMerek', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByFilterMerekDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterMerek', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByNoOpname() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noOpname', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByNoOpnameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noOpname', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTanggalOpname() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalOpname', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTanggalOpnameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalOpname', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTotalItemDiperiksa() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemDiperiksa', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTotalItemDiperiksaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemDiperiksa', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTotalItemSurplus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSurplus', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTotalItemSurplusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSurplus', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTotalItemSusut() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSusut', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByTotalItemSusutDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSusut', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension StockOpnameLocalQuerySortThenBy
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QSortThenBy> {
  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByCompletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completedAt', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByFilterKategori() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterKategori', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByFilterKategoriDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterKategori', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByFilterMerek() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterMerek', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByFilterMerekDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'filterMerek', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByNoOpname() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noOpname', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByNoOpnameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noOpname', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTanggalOpname() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalOpname', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTanggalOpnameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tanggalOpname', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTotalItemDiperiksa() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemDiperiksa', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTotalItemDiperiksaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemDiperiksa', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTotalItemSurplus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSurplus', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTotalItemSurplusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSurplus', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTotalItemSusut() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSusut', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByTotalItemSusutDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalItemSusut', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension StockOpnameLocalQueryWhereDistinct
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct> {
  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByCatatan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByCompletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completedAt');
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByFilterKategori({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'filterKategori',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByFilterMerek({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'filterMerek', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByNoOpname({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noOpname', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByOfficerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'officerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct> distinctByStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByTanggalOpname() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tanggalOpname');
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByTotalItemDiperiksa() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalItemDiperiksa');
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByTotalItemSurplus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalItemSurplus');
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByTotalItemSusut() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalItemSusut');
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<StockOpnameLocal, StockOpnameLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension StockOpnameLocalQueryProperty
    on QueryBuilder<StockOpnameLocal, StockOpnameLocal, QQueryProperty> {
  QueryBuilder<StockOpnameLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations> catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<StockOpnameLocal, DateTime?, QQueryOperations>
  completedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completedAt');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations>
  filterKategoriProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'filterKategori');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations>
  filterMerekProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'filterMerek');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<StockOpnameLocal, List<OpnameItemEmbed>, QQueryOperations>
  itemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'items');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations> noOpnameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noOpname');
    });
  }

  QueryBuilder<StockOpnameLocal, String?, QQueryOperations>
  officerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'officerId');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<StockOpnameLocal, DateTime, QQueryOperations>
  tanggalOpnameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tanggalOpname');
    });
  }

  QueryBuilder<StockOpnameLocal, int, QQueryOperations>
  totalItemDiperiksaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalItemDiperiksa');
    });
  }

  QueryBuilder<StockOpnameLocal, int, QQueryOperations>
  totalItemSurplusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalItemSurplus');
    });
  }

  QueryBuilder<StockOpnameLocal, int, QQueryOperations>
  totalItemSusutProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalItemSusut');
    });
  }

  QueryBuilder<StockOpnameLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<StockOpnameLocal, String, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetInventoryLogLocalCollection on Isar {
  IsarCollection<InventoryLogLocal> get inventoryLogLocals => this.collection();
}

const InventoryLogLocalSchema = CollectionSchema(
  name: r'InventoryLogLocal',
  id: 8824348302310193886,
  properties: {
    r'catatan': PropertySchema(id: 0, name: r'catatan', type: IsarType.string),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'id': PropertySchema(id: 2, name: r'id', type: IsarType.string),
    r'mutationCategory': PropertySchema(
      id: 3,
      name: r'mutationCategory',
      type: IsarType.string,
    ),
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
    r'qtyPerubahan': PropertySchema(
      id: 6,
      name: r'qtyPerubahan',
      type: IsarType.long,
    ),
    r'qtySaldoAkhir': PropertySchema(
      id: 7,
      name: r'qtySaldoAkhir',
      type: IsarType.long,
    ),
    r'qtySebelum': PropertySchema(
      id: 8,
      name: r'qtySebelum',
      type: IsarType.long,
    ),
    r'rackId': PropertySchema(id: 9, name: r'rackId', type: IsarType.string),
    r'refDocNo': PropertySchema(
      id: 10,
      name: r'refDocNo',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 11,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'tipeMutasi': PropertySchema(
      id: 12,
      name: r'tipeMutasi',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 13,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 14,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _inventoryLogLocalEstimateSize,
  serialize: _inventoryLogLocalSerialize,
  deserialize: _inventoryLogLocalDeserialize,
  deserializeProp: _inventoryLogLocalDeserializeProp,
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
  },
  links: {},
  embeddedSchemas: {},

  getId: _inventoryLogLocalGetId,
  getLinks: _inventoryLogLocalGetLinks,
  attach: _inventoryLogLocalAttach,
  version: '3.4.1',
);

int _inventoryLogLocalEstimateSize(
  InventoryLogLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catatan.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.mutationCategory.length * 3;
  {
    final value = object.officerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.productId.length * 3;
  {
    final value = object.rackId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.refDocNo.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.tipeMutasi.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _inventoryLogLocalSerialize(
  InventoryLogLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catatan);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.id);
  writer.writeString(offsets[3], object.mutationCategory);
  writer.writeString(offsets[4], object.officerId);
  writer.writeString(offsets[5], object.productId);
  writer.writeLong(offsets[6], object.qtyPerubahan);
  writer.writeLong(offsets[7], object.qtySaldoAkhir);
  writer.writeLong(offsets[8], object.qtySebelum);
  writer.writeString(offsets[9], object.rackId);
  writer.writeString(offsets[10], object.refDocNo);
  writer.writeString(offsets[11], object.syncStatus);
  writer.writeString(offsets[12], object.tipeMutasi);
  writer.writeDateTime(offsets[13], object.updatedAt);
  writer.writeString(offsets[14], object.warehouseId);
}

InventoryLogLocal _inventoryLogLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = InventoryLogLocal();
  object.catatan = reader.readString(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.id = reader.readString(offsets[2]);
  object.isarId = id;
  object.mutationCategory = reader.readString(offsets[3]);
  object.officerId = reader.readStringOrNull(offsets[4]);
  object.productId = reader.readString(offsets[5]);
  object.qtyPerubahan = reader.readLong(offsets[6]);
  object.qtySaldoAkhir = reader.readLong(offsets[7]);
  object.qtySebelum = reader.readLong(offsets[8]);
  object.rackId = reader.readStringOrNull(offsets[9]);
  object.refDocNo = reader.readString(offsets[10]);
  object.syncStatus = reader.readString(offsets[11]);
  object.tipeMutasi = reader.readString(offsets[12]);
  object.updatedAt = reader.readDateTime(offsets[13]);
  object.warehouseId = reader.readString(offsets[14]);
  return object;
}

P _inventoryLogLocalDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readDateTime(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _inventoryLogLocalGetId(InventoryLogLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _inventoryLogLocalGetLinks(
  InventoryLogLocal object,
) {
  return [];
}

void _inventoryLogLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  InventoryLogLocal object,
) {
  object.isarId = id;
}

extension InventoryLogLocalByIndex on IsarCollection<InventoryLogLocal> {
  Future<InventoryLogLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  InventoryLogLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<InventoryLogLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<InventoryLogLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(InventoryLogLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(InventoryLogLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<InventoryLogLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<InventoryLogLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }
}

extension InventoryLogLocalQueryWhereSort
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QWhere> {
  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension InventoryLogLocalQueryWhere
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QWhereClause> {
  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
  productIdEqualTo(String productId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'productId', value: [productId]),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterWhereClause>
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

extension InventoryLogLocalQueryFilter
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QFilterCondition> {
  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  catatanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  catatanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'catatan', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'mutationCategory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'mutationCategory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'mutationCategory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'mutationCategory',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'mutationCategory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'mutationCategory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'mutationCategory',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'mutationCategory',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'mutationCategory', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  mutationCategoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'mutationCategory', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  officerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  officerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'officerId'),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  officerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  officerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'officerId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtyPerubahanEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyPerubahan', value: value),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtyPerubahanGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyPerubahan',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtyPerubahanLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyPerubahan',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtyPerubahanBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyPerubahan',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtySaldoAkhirEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtySaldoAkhir', value: value),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtySaldoAkhirGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtySaldoAkhir',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtySaldoAkhirLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtySaldoAkhir',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtySaldoAkhirBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtySaldoAkhir',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  qtySebelumEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtySebelum', value: value),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'rackId'),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'rackId'),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdEqualTo(String? value, {bool caseSensitive = true}) {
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdGreaterThan(
    String? value, {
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdLessThan(
    String? value, {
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdBetween(
    String? lower,
    String? upper, {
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rackId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  rackIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'rackId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'refDocNo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'refDocNo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'refDocNo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'refDocNo',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'refDocNo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'refDocNo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'refDocNo',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'refDocNo',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'refDocNo', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  refDocNoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'refDocNo', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'tipeMutasi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tipeMutasi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tipeMutasi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tipeMutasi',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'tipeMutasi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'tipeMutasi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'tipeMutasi',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'tipeMutasi',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tipeMutasi', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  tipeMutasiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'tipeMutasi', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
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

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension InventoryLogLocalQueryObject
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QFilterCondition> {}

extension InventoryLogLocalQueryLinks
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QFilterCondition> {}

extension InventoryLogLocalQuerySortBy
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QSortBy> {
  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByMutationCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationCategory', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByMutationCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationCategory', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByQtyPerubahan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyPerubahan', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByQtyPerubahanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyPerubahan', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByQtySaldoAkhir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySaldoAkhir', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByQtySaldoAkhirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySaldoAkhir', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByQtySebelum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByQtySebelumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByRefDocNo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refDocNo', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByRefDocNoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refDocNo', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByTipeMutasi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeMutasi', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByTipeMutasiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeMutasi', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension InventoryLogLocalQuerySortThenBy
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QSortThenBy> {
  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByCatatan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByCatatanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catatan', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByMutationCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationCategory', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByMutationCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mutationCategory', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByOfficerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByOfficerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'officerId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByProductId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByProductIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByQtyPerubahan() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyPerubahan', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByQtyPerubahanDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtyPerubahan', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByQtySaldoAkhir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySaldoAkhir', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByQtySaldoAkhirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySaldoAkhir', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByQtySebelum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByQtySebelumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qtySebelum', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByRackId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByRackIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rackId', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByRefDocNo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refDocNo', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByRefDocNoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refDocNo', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByTipeMutasi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeMutasi', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByTipeMutasiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeMutasi', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension InventoryLogLocalQueryWhereDistinct
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct> {
  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByCatatan({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catatan', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByMutationCategory({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'mutationCategory',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByOfficerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'officerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByProductId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByQtyPerubahan() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtyPerubahan');
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByQtySaldoAkhir() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtySaldoAkhir');
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByQtySebelum() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qtySebelum');
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByRackId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rackId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByRefDocNo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'refDocNo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByTipeMutasi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipeMutasi', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<InventoryLogLocal, InventoryLogLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension InventoryLogLocalQueryProperty
    on QueryBuilder<InventoryLogLocal, InventoryLogLocal, QQueryProperty> {
  QueryBuilder<InventoryLogLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations> catatanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catatan');
    });
  }

  QueryBuilder<InventoryLogLocal, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations>
  mutationCategoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mutationCategory');
    });
  }

  QueryBuilder<InventoryLogLocal, String?, QQueryOperations>
  officerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'officerId');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations>
  productIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productId');
    });
  }

  QueryBuilder<InventoryLogLocal, int, QQueryOperations>
  qtyPerubahanProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtyPerubahan');
    });
  }

  QueryBuilder<InventoryLogLocal, int, QQueryOperations>
  qtySaldoAkhirProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtySaldoAkhir');
    });
  }

  QueryBuilder<InventoryLogLocal, int, QQueryOperations> qtySebelumProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qtySebelum');
    });
  }

  QueryBuilder<InventoryLogLocal, String?, QQueryOperations> rackIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rackId');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations> refDocNoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'refDocNo');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations>
  tipeMutasiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipeMutasi');
    });
  }

  QueryBuilder<InventoryLogLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<InventoryLogLocal, String, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetWmsTaskLocalCollection on Isar {
  IsarCollection<WmsTaskLocal> get wmsTaskLocals => this.collection();
}

const WmsTaskLocalSchema = CollectionSchema(
  name: r'WmsTaskLocal',
  id: -4102032684009373451,
  properties: {
    r'assignedToId': PropertySchema(
      id: 0,
      name: r'assignedToId',
      type: IsarType.string,
    ),
    r'createdById': PropertySchema(
      id: 1,
      name: r'createdById',
      type: IsarType.string,
    ),
    r'docTypeLabel': PropertySchema(
      id: 2,
      name: r'docTypeLabel',
      type: IsarType.string,
    ),
    r'finishedAt': PropertySchema(
      id: 3,
      name: r'finishedAt',
      type: IsarType.dateTime,
    ),
    r'id': PropertySchema(id: 4, name: r'id', type: IsarType.string),
    r'items': PropertySchema(
      id: 5,
      name: r'items',
      type: IsarType.objectList,

      target: r'WmsTaskItemEmbed',
    ),
    r'kemajuanPersen': PropertySchema(
      id: 6,
      name: r'kemajuanPersen',
      type: IsarType.long,
    ),
    r'noTugas': PropertySchema(id: 7, name: r'noTugas', type: IsarType.string),
    r'prioritas': PropertySchema(
      id: 8,
      name: r'prioritas',
      type: IsarType.string,
    ),
    r'startedAt': PropertySchema(
      id: 9,
      name: r'startedAt',
      type: IsarType.dateTime,
    ),
    r'status': PropertySchema(id: 10, name: r'status', type: IsarType.string),
    r'syncStatus': PropertySchema(
      id: 11,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'targetDate': PropertySchema(
      id: 12,
      name: r'targetDate',
      type: IsarType.dateTime,
    ),
    r'tipeTugas': PropertySchema(
      id: 13,
      name: r'tipeTugas',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 14,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 15,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _wmsTaskLocalEstimateSize,
  serialize: _wmsTaskLocalSerialize,
  deserialize: _wmsTaskLocalDeserialize,
  deserializeProp: _wmsTaskLocalDeserializeProp,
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
    r'noTugas': IndexSchema(
      id: -4822288162400082709,
      name: r'noTugas',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'noTugas',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {r'WmsTaskItemEmbed': WmsTaskItemEmbedSchema},

  getId: _wmsTaskLocalGetId,
  getLinks: _wmsTaskLocalGetLinks,
  attach: _wmsTaskLocalAttach,
  version: '3.4.1',
);

int _wmsTaskLocalEstimateSize(
  WmsTaskLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.assignedToId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.createdById;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.docTypeLabel.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.items.length * 3;
  {
    final offsets = allOffsets[WmsTaskItemEmbed]!;
    for (var i = 0; i < object.items.length; i++) {
      final value = object.items[i];
      bytesCount += WmsTaskItemEmbedSchema.estimateSize(
        value,
        offsets,
        allOffsets,
      );
    }
  }
  bytesCount += 3 + object.noTugas.length * 3;
  bytesCount += 3 + object.prioritas.length * 3;
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.tipeTugas.length * 3;
  bytesCount += 3 + object.warehouseId.length * 3;
  return bytesCount;
}

void _wmsTaskLocalSerialize(
  WmsTaskLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.assignedToId);
  writer.writeString(offsets[1], object.createdById);
  writer.writeString(offsets[2], object.docTypeLabel);
  writer.writeDateTime(offsets[3], object.finishedAt);
  writer.writeString(offsets[4], object.id);
  writer.writeObjectList<WmsTaskItemEmbed>(
    offsets[5],
    allOffsets,
    WmsTaskItemEmbedSchema.serialize,
    object.items,
  );
  writer.writeLong(offsets[6], object.kemajuanPersen);
  writer.writeString(offsets[7], object.noTugas);
  writer.writeString(offsets[8], object.prioritas);
  writer.writeDateTime(offsets[9], object.startedAt);
  writer.writeString(offsets[10], object.status);
  writer.writeString(offsets[11], object.syncStatus);
  writer.writeDateTime(offsets[12], object.targetDate);
  writer.writeString(offsets[13], object.tipeTugas);
  writer.writeDateTime(offsets[14], object.updatedAt);
  writer.writeString(offsets[15], object.warehouseId);
}

WmsTaskLocal _wmsTaskLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WmsTaskLocal();
  object.assignedToId = reader.readStringOrNull(offsets[0]);
  object.createdById = reader.readStringOrNull(offsets[1]);
  object.docTypeLabel = reader.readString(offsets[2]);
  object.finishedAt = reader.readDateTimeOrNull(offsets[3]);
  object.id = reader.readString(offsets[4]);
  object.isarId = id;
  object.items =
      reader.readObjectList<WmsTaskItemEmbed>(
        offsets[5],
        WmsTaskItemEmbedSchema.deserialize,
        allOffsets,
        WmsTaskItemEmbed(),
      ) ??
      [];
  object.kemajuanPersen = reader.readLong(offsets[6]);
  object.noTugas = reader.readString(offsets[7]);
  object.prioritas = reader.readString(offsets[8]);
  object.startedAt = reader.readDateTimeOrNull(offsets[9]);
  object.status = reader.readString(offsets[10]);
  object.syncStatus = reader.readString(offsets[11]);
  object.targetDate = reader.readDateTime(offsets[12]);
  object.tipeTugas = reader.readString(offsets[13]);
  object.updatedAt = reader.readDateTime(offsets[14]);
  object.warehouseId = reader.readString(offsets[15]);
  return object;
}

P _wmsTaskLocalDeserializeProp<P>(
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
      return (reader.readDateTimeOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readObjectList<WmsTaskItemEmbed>(
                offset,
                WmsTaskItemEmbedSchema.deserialize,
                allOffsets,
                WmsTaskItemEmbed(),
              ) ??
              [])
          as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readDateTime(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readDateTime(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _wmsTaskLocalGetId(WmsTaskLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _wmsTaskLocalGetLinks(WmsTaskLocal object) {
  return [];
}

void _wmsTaskLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  WmsTaskLocal object,
) {
  object.isarId = id;
}

extension WmsTaskLocalByIndex on IsarCollection<WmsTaskLocal> {
  Future<WmsTaskLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  WmsTaskLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<WmsTaskLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<WmsTaskLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(WmsTaskLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(WmsTaskLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<WmsTaskLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(List<WmsTaskLocal> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }

  Future<WmsTaskLocal?> getByNoTugas(String noTugas) {
    return getByIndex(r'noTugas', [noTugas]);
  }

  WmsTaskLocal? getByNoTugasSync(String noTugas) {
    return getByIndexSync(r'noTugas', [noTugas]);
  }

  Future<bool> deleteByNoTugas(String noTugas) {
    return deleteByIndex(r'noTugas', [noTugas]);
  }

  bool deleteByNoTugasSync(String noTugas) {
    return deleteByIndexSync(r'noTugas', [noTugas]);
  }

  Future<List<WmsTaskLocal?>> getAllByNoTugas(List<String> noTugasValues) {
    final values = noTugasValues.map((e) => [e]).toList();
    return getAllByIndex(r'noTugas', values);
  }

  List<WmsTaskLocal?> getAllByNoTugasSync(List<String> noTugasValues) {
    final values = noTugasValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'noTugas', values);
  }

  Future<int> deleteAllByNoTugas(List<String> noTugasValues) {
    final values = noTugasValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'noTugas', values);
  }

  int deleteAllByNoTugasSync(List<String> noTugasValues) {
    final values = noTugasValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'noTugas', values);
  }

  Future<Id> putByNoTugas(WmsTaskLocal object) {
    return putByIndex(r'noTugas', object);
  }

  Id putByNoTugasSync(WmsTaskLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'noTugas', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByNoTugas(List<WmsTaskLocal> objects) {
    return putAllByIndex(r'noTugas', objects);
  }

  List<Id> putAllByNoTugasSync(
    List<WmsTaskLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'noTugas', objects, saveLinks: saveLinks);
  }
}

extension WmsTaskLocalQueryWhereSort
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QWhere> {
  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension WmsTaskLocalQueryWhere
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QWhereClause> {
  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> isarIdEqualTo(
    Id isarId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> isarIdNotEqualTo(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> isarIdGreaterThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> isarIdLessThan(
    Id isarId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> isarIdBetween(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> idEqualTo(
    String id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> noTugasEqualTo(
    String noTugas,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'noTugas', value: [noTugas]),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterWhereClause> noTugasNotEqualTo(
    String noTugas,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noTugas',
                lower: [],
                upper: [noTugas],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noTugas',
                lower: [noTugas],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noTugas',
                lower: [noTugas],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'noTugas',
                lower: [],
                upper: [noTugas],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension WmsTaskLocalQueryFilter
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QFilterCondition> {
  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'assignedToId'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'assignedToId'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'assignedToId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'assignedToId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'assignedToId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'assignedToId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'assignedToId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'assignedToId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'assignedToId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'assignedToId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'assignedToId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  assignedToIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'assignedToId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'createdById'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'createdById'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'createdById',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdById',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdById',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdById',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'createdById',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'createdById',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'createdById',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'createdById',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdById', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  createdByIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'createdById', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'docTypeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'docTypeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'docTypeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'docTypeLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'docTypeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'docTypeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'docTypeLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'docTypeLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'docTypeLabel', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  docTypeLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'docTypeLabel', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  finishedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'finishedAt'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  finishedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'finishedAt'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  finishedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'finishedAt', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  finishedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'finishedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  finishedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'finishedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  finishedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'finishedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idEqualTo(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idBetween(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idStartsWith(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idEndsWith(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idContains(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idMatches(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> isarIdEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> isarIdBetween(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  itemsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, true, length, true);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  itemsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, 0, true);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  itemsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, false, 999999, true);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  itemsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', 0, true, length, include);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  itemsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'items', length, include, 999999, true);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  kemajuanPersenEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'kemajuanPersen', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  kemajuanPersenGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'kemajuanPersen',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  kemajuanPersenLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'kemajuanPersen',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  kemajuanPersenBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'kemajuanPersen',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noTugas',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'noTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'noTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'noTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'noTugas',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'noTugas', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  noTugasIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'noTugas', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'prioritas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'prioritas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'prioritas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'prioritas',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'prioritas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'prioritas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'prioritas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'prioritas',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'prioritas', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  prioritasIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'prioritas', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  startedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'startedAt'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  startedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'startedAt'),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  startedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'startedAt', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  startedAtGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'startedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  startedAtLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'startedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  startedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'startedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> statusEqualTo(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> statusBetween(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> statusMatches(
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'status', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  targetDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'targetDate', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  targetDateGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'targetDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  targetDateLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'targetDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  targetDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'targetDate',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'tipeTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'tipeTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'tipeTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'tipeTugas',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'tipeTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'tipeTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'tipeTugas',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'tipeTugas',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'tipeTugas', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  tipeTugasIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'tipeTugas', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension WmsTaskLocalQueryObject
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QFilterCondition> {
  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterFilterCondition> itemsElement(
    FilterQuery<WmsTaskItemEmbed> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'items');
    });
  }
}

extension WmsTaskLocalQueryLinks
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QFilterCondition> {}

extension WmsTaskLocalQuerySortBy
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QSortBy> {
  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByAssignedToId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assignedToId', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByAssignedToIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assignedToId', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByCreatedById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdById', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByCreatedByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdById', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByDocTypeLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docTypeLabel', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByDocTypeLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docTypeLabel', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByFinishedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finishedAt', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByFinishedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finishedAt', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByKemajuanPersen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kemajuanPersen', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByKemajuanPersenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kemajuanPersen', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByNoTugas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noTugas', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByNoTugasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noTugas', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByPrioritas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prioritas', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByPrioritasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prioritas', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByStartedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByTargetDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetDate', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByTargetDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetDate', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByTipeTugas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeTugas', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByTipeTugasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeTugas', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension WmsTaskLocalQuerySortThenBy
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QSortThenBy> {
  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByAssignedToId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assignedToId', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByAssignedToIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assignedToId', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByCreatedById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdById', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByCreatedByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdById', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByDocTypeLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docTypeLabel', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByDocTypeLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docTypeLabel', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByFinishedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finishedAt', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByFinishedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finishedAt', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByKemajuanPersen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kemajuanPersen', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByKemajuanPersenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kemajuanPersen', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByNoTugas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noTugas', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByNoTugasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noTugas', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByPrioritas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prioritas', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByPrioritasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'prioritas', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByStartedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startedAt', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByTargetDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetDate', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByTargetDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetDate', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByTipeTugas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeTugas', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByTipeTugasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipeTugas', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy> thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension WmsTaskLocalQueryWhereDistinct
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> {
  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByAssignedToId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'assignedToId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByCreatedById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdById', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByDocTypeLabel({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'docTypeLabel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByFinishedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'finishedAt');
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct>
  distinctByKemajuanPersen() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kemajuanPersen');
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByNoTugas({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noTugas', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByPrioritas({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'prioritas', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByStartedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startedAt');
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByTargetDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetDate');
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByTipeTugas({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipeTugas', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<WmsTaskLocal, WmsTaskLocal, QDistinct> distinctByWarehouseId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension WmsTaskLocalQueryProperty
    on QueryBuilder<WmsTaskLocal, WmsTaskLocal, QQueryProperty> {
  QueryBuilder<WmsTaskLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<WmsTaskLocal, String?, QQueryOperations> assignedToIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'assignedToId');
    });
  }

  QueryBuilder<WmsTaskLocal, String?, QQueryOperations> createdByIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdById');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> docTypeLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'docTypeLabel');
    });
  }

  QueryBuilder<WmsTaskLocal, DateTime?, QQueryOperations> finishedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'finishedAt');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WmsTaskLocal, List<WmsTaskItemEmbed>, QQueryOperations>
  itemsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'items');
    });
  }

  QueryBuilder<WmsTaskLocal, int, QQueryOperations> kemajuanPersenProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kemajuanPersen');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> noTugasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noTugas');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> prioritasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'prioritas');
    });
  }

  QueryBuilder<WmsTaskLocal, DateTime?, QQueryOperations> startedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startedAt');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<WmsTaskLocal, DateTime, QQueryOperations> targetDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetDate');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> tipeTugasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipeTugas');
    });
  }

  QueryBuilder<WmsTaskLocal, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<WmsTaskLocal, String, QQueryOperations> warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetNotificationLocalCollection on Isar {
  IsarCollection<NotificationLocal> get notificationLocals => this.collection();
}

const NotificationLocalSchema = CollectionSchema(
  name: r'NotificationLocal',
  id: -8749176412387908317,
  properties: {
    r'actionHint': PropertySchema(
      id: 0,
      name: r'actionHint',
      type: IsarType.string,
    ),
    r'actionLabel': PropertySchema(
      id: 1,
      name: r'actionLabel',
      type: IsarType.string,
    ),
    r'category': PropertySchema(
      id: 2,
      name: r'category',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 3,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'id': PropertySchema(id: 4, name: r'id', type: IsarType.string),
    r'isAlert': PropertySchema(id: 5, name: r'isAlert', type: IsarType.bool),
    r'isRead': PropertySchema(id: 6, name: r'isRead', type: IsarType.bool),
    r'message': PropertySchema(id: 7, name: r'message', type: IsarType.string),
    r'notifType': PropertySchema(
      id: 8,
      name: r'notifType',
      type: IsarType.string,
    ),
    r'recipientUserId': PropertySchema(
      id: 9,
      name: r'recipientUserId',
      type: IsarType.string,
    ),
    r'refCode': PropertySchema(id: 10, name: r'refCode', type: IsarType.string),
    r'sourceModule': PropertySchema(
      id: 11,
      name: r'sourceModule',
      type: IsarType.string,
    ),
    r'syncStatus': PropertySchema(
      id: 12,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'title': PropertySchema(id: 13, name: r'title', type: IsarType.string),
    r'updatedAt': PropertySchema(
      id: 14,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'warehouseId': PropertySchema(
      id: 15,
      name: r'warehouseId',
      type: IsarType.string,
    ),
  },

  estimateSize: _notificationLocalEstimateSize,
  serialize: _notificationLocalSerialize,
  deserialize: _notificationLocalDeserialize,
  deserializeProp: _notificationLocalDeserializeProp,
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
  },
  links: {},
  embeddedSchemas: {},

  getId: _notificationLocalGetId,
  getLinks: _notificationLocalGetLinks,
  attach: _notificationLocalAttach,
  version: '3.4.1',
);

int _notificationLocalEstimateSize(
  NotificationLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.actionHint.length * 3;
  bytesCount += 3 + object.actionLabel.length * 3;
  bytesCount += 3 + object.category.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.message.length * 3;
  bytesCount += 3 + object.notifType.length * 3;
  {
    final value = object.recipientUserId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.refCode.length * 3;
  bytesCount += 3 + object.sourceModule.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.title.length * 3;
  {
    final value = object.warehouseId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _notificationLocalSerialize(
  NotificationLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.actionHint);
  writer.writeString(offsets[1], object.actionLabel);
  writer.writeString(offsets[2], object.category);
  writer.writeDateTime(offsets[3], object.createdAt);
  writer.writeString(offsets[4], object.id);
  writer.writeBool(offsets[5], object.isAlert);
  writer.writeBool(offsets[6], object.isRead);
  writer.writeString(offsets[7], object.message);
  writer.writeString(offsets[8], object.notifType);
  writer.writeString(offsets[9], object.recipientUserId);
  writer.writeString(offsets[10], object.refCode);
  writer.writeString(offsets[11], object.sourceModule);
  writer.writeString(offsets[12], object.syncStatus);
  writer.writeString(offsets[13], object.title);
  writer.writeDateTime(offsets[14], object.updatedAt);
  writer.writeString(offsets[15], object.warehouseId);
}

NotificationLocal _notificationLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = NotificationLocal();
  object.actionHint = reader.readString(offsets[0]);
  object.actionLabel = reader.readString(offsets[1]);
  object.category = reader.readString(offsets[2]);
  object.createdAt = reader.readDateTime(offsets[3]);
  object.id = reader.readString(offsets[4]);
  object.isAlert = reader.readBool(offsets[5]);
  object.isRead = reader.readBool(offsets[6]);
  object.isarId = id;
  object.message = reader.readString(offsets[7]);
  object.notifType = reader.readString(offsets[8]);
  object.recipientUserId = reader.readStringOrNull(offsets[9]);
  object.refCode = reader.readString(offsets[10]);
  object.sourceModule = reader.readString(offsets[11]);
  object.syncStatus = reader.readString(offsets[12]);
  object.title = reader.readString(offsets[13]);
  object.updatedAt = reader.readDateTime(offsets[14]);
  object.warehouseId = reader.readStringOrNull(offsets[15]);
  return object;
}

P _notificationLocalDeserializeProp<P>(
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
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readBool(offset)) as P;
    case 6:
      return (reader.readBool(offset)) as P;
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
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _notificationLocalGetId(NotificationLocal object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _notificationLocalGetLinks(
  NotificationLocal object,
) {
  return [];
}

void _notificationLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  NotificationLocal object,
) {
  object.isarId = id;
}

extension NotificationLocalByIndex on IsarCollection<NotificationLocal> {
  Future<NotificationLocal?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  NotificationLocal? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<NotificationLocal?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<NotificationLocal?> getAllByIdSync(List<String> idValues) {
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

  Future<Id> putById(NotificationLocal object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(NotificationLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<NotificationLocal> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(
    List<NotificationLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }
}

extension NotificationLocalQueryWhereSort
    on QueryBuilder<NotificationLocal, NotificationLocal, QWhere> {
  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension NotificationLocalQueryWhere
    on QueryBuilder<NotificationLocal, NotificationLocal, QWhereClause> {
  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhereClause>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhereClause>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhereClause>
  idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'id', value: [id]),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterWhereClause>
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
}

extension NotificationLocalQueryFilter
    on QueryBuilder<NotificationLocal, NotificationLocal, QFilterCondition> {
  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'actionHint',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actionHint',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actionHint',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actionHint',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'actionHint',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'actionHint',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'actionHint',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'actionHint',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actionHint', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionHintIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'actionHint', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'actionLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actionLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actionLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actionLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'actionLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'actionLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'actionLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'actionLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actionLabel', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  actionLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'actionLabel', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'category',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'category',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'category',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'category', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  categoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'category', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  isAlertEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isAlert', value: value),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  isReadEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isRead', value: value),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'message',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'message',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'message',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'message',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'message',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'message',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'message',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'message',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'message', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  messageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'message', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'notifType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'notifType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'notifType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'notifType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'notifType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'notifType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'notifType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'notifType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'notifType', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  notifTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'notifType', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'recipientUserId'),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'recipientUserId'),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'recipientUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'recipientUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'recipientUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'recipientUserId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'recipientUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'recipientUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'recipientUserId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'recipientUserId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'recipientUserId', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  recipientUserIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'recipientUserId', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'refCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'refCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'refCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'refCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'refCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'refCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'refCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'refCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'refCode', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  refCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'refCode', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'sourceModule',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'sourceModule',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'sourceModule',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'sourceModule',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'sourceModule',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'sourceModule',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'sourceModule',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'sourceModule',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sourceModule', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  sourceModuleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sourceModule', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'title',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'title',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  warehouseIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'warehouseId'),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  warehouseIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'warehouseId'),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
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

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  warehouseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'warehouseId', value: ''),
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterFilterCondition>
  warehouseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'warehouseId', value: ''),
      );
    });
  }
}

extension NotificationLocalQueryObject
    on QueryBuilder<NotificationLocal, NotificationLocal, QFilterCondition> {}

extension NotificationLocalQueryLinks
    on QueryBuilder<NotificationLocal, NotificationLocal, QFilterCondition> {}

extension NotificationLocalQuerySortBy
    on QueryBuilder<NotificationLocal, NotificationLocal, QSortBy> {
  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByActionHint() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionHint', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByActionHintDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionHint', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByActionLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionLabel', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByActionLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionLabel', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByIsAlert() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAlert', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByIsAlertDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAlert', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByIsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isRead', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByIsReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isRead', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByNotifType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notifType', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByNotifTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notifType', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByRecipientUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipientUserId', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByRecipientUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipientUserId', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByRefCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refCode', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByRefCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refCode', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortBySourceModule() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceModule', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortBySourceModuleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceModule', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  sortByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension NotificationLocalQuerySortThenBy
    on QueryBuilder<NotificationLocal, NotificationLocal, QSortThenBy> {
  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByActionHint() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionHint', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByActionHintDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionHint', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByActionLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionLabel', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByActionLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionLabel', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByIsAlert() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAlert', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByIsAlertDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAlert', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByIsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isRead', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByIsReadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isRead', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByNotifType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notifType', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByNotifTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notifType', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByRecipientUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipientUserId', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByRecipientUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipientUserId', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByRefCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refCode', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByRefCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refCode', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenBySourceModule() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceModule', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenBySourceModuleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceModule', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByWarehouseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.asc);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QAfterSortBy>
  thenByWarehouseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'warehouseId', Sort.desc);
    });
  }
}

extension NotificationLocalQueryWhereDistinct
    on QueryBuilder<NotificationLocal, NotificationLocal, QDistinct> {
  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByActionHint({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actionHint', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByActionLabel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actionLabel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByCategory({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'category', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct> distinctById({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByIsAlert() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isAlert');
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByIsRead() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isRead');
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByMessage({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'message', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByNotifType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notifType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByRecipientUserId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'recipientUserId',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByRefCode({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'refCode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctBySourceModule({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sourceModule', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctBySyncStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<NotificationLocal, NotificationLocal, QDistinct>
  distinctByWarehouseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'warehouseId', caseSensitive: caseSensitive);
    });
  }
}

extension NotificationLocalQueryProperty
    on QueryBuilder<NotificationLocal, NotificationLocal, QQueryProperty> {
  QueryBuilder<NotificationLocal, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations>
  actionHintProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actionHint');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations>
  actionLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actionLabel');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations> categoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'category');
    });
  }

  QueryBuilder<NotificationLocal, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<NotificationLocal, bool, QQueryOperations> isAlertProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isAlert');
    });
  }

  QueryBuilder<NotificationLocal, bool, QQueryOperations> isReadProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isRead');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations> messageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'message');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations>
  notifTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notifType');
    });
  }

  QueryBuilder<NotificationLocal, String?, QQueryOperations>
  recipientUserIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recipientUserId');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations> refCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'refCode');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations>
  sourceModuleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sourceModule');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations>
  syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<NotificationLocal, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<NotificationLocal, DateTime, QQueryOperations>
  updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<NotificationLocal, String?, QQueryOperations>
  warehouseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warehouseId');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const OpnameItemEmbedSchema = Schema(
  name: r'OpnameItemEmbed',
  id: 3903783713683069719,
  properties: {
    r'productId': PropertySchema(
      id: 0,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyFisik': PropertySchema(id: 1, name: r'qtyFisik', type: IsarType.long),
    r'qtySistem': PropertySchema(
      id: 2,
      name: r'qtySistem',
      type: IsarType.long,
    ),
    r'selisih': PropertySchema(id: 3, name: r'selisih', type: IsarType.long),
    r'statusItem': PropertySchema(
      id: 4,
      name: r'statusItem',
      type: IsarType.string,
    ),
  },

  estimateSize: _opnameItemEmbedEstimateSize,
  serialize: _opnameItemEmbedSerialize,
  deserialize: _opnameItemEmbedDeserialize,
  deserializeProp: _opnameItemEmbedDeserializeProp,
);

int _opnameItemEmbedEstimateSize(
  OpnameItemEmbed object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.productId.length * 3;
  bytesCount += 3 + object.statusItem.length * 3;
  return bytesCount;
}

void _opnameItemEmbedSerialize(
  OpnameItemEmbed object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.productId);
  writer.writeLong(offsets[1], object.qtyFisik);
  writer.writeLong(offsets[2], object.qtySistem);
  writer.writeLong(offsets[3], object.selisih);
  writer.writeString(offsets[4], object.statusItem);
}

OpnameItemEmbed _opnameItemEmbedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = OpnameItemEmbed();
  object.productId = reader.readString(offsets[0]);
  object.qtyFisik = reader.readLong(offsets[1]);
  object.qtySistem = reader.readLong(offsets[2]);
  object.selisih = reader.readLong(offsets[3]);
  object.statusItem = reader.readString(offsets[4]);
  return object;
}

P _opnameItemEmbedDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension OpnameItemEmbedQueryFilter
    on QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QFilterCondition> {
  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtyFisikEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyFisik', value: value),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtyFisikGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyFisik',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtyFisikLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyFisik',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtyFisikBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyFisik',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtySistemEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtySistem', value: value),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtySistemGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtySistem',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtySistemLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtySistem',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  qtySistemBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtySistem',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  selisihEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'selisih', value: value),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  selisihGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'selisih',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  selisihLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'selisih',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  selisihBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'selisih',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'statusItem',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'statusItem',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'statusItem',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'statusItem',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'statusItem',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'statusItem',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'statusItem',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'statusItem',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'statusItem', value: ''),
      );
    });
  }

  QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QAfterFilterCondition>
  statusItemIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'statusItem', value: ''),
      );
    });
  }
}

extension OpnameItemEmbedQueryObject
    on QueryBuilder<OpnameItemEmbed, OpnameItemEmbed, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const WmsTaskItemEmbedSchema = Schema(
  name: r'WmsTaskItemEmbed',
  id: -3958894980803802425,
  properties: {
    r'productId': PropertySchema(
      id: 0,
      name: r'productId',
      type: IsarType.string,
    ),
    r'qtyDiminta': PropertySchema(
      id: 1,
      name: r'qtyDiminta',
      type: IsarType.long,
    ),
    r'qtyDiproses': PropertySchema(
      id: 2,
      name: r'qtyDiproses',
      type: IsarType.long,
    ),
    r'rackAsalId': PropertySchema(
      id: 3,
      name: r'rackAsalId',
      type: IsarType.string,
    ),
    r'rackTujuanId': PropertySchema(
      id: 4,
      name: r'rackTujuanId',
      type: IsarType.string,
    ),
    r'satuan': PropertySchema(id: 5, name: r'satuan', type: IsarType.string),
  },

  estimateSize: _wmsTaskItemEmbedEstimateSize,
  serialize: _wmsTaskItemEmbedSerialize,
  deserialize: _wmsTaskItemEmbedDeserialize,
  deserializeProp: _wmsTaskItemEmbedDeserializeProp,
);

int _wmsTaskItemEmbedEstimateSize(
  WmsTaskItemEmbed object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.productId.length * 3;
  {
    final value = object.rackAsalId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.rackTujuanId.length * 3;
  bytesCount += 3 + object.satuan.length * 3;
  return bytesCount;
}

void _wmsTaskItemEmbedSerialize(
  WmsTaskItemEmbed object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.productId);
  writer.writeLong(offsets[1], object.qtyDiminta);
  writer.writeLong(offsets[2], object.qtyDiproses);
  writer.writeString(offsets[3], object.rackAsalId);
  writer.writeString(offsets[4], object.rackTujuanId);
  writer.writeString(offsets[5], object.satuan);
}

WmsTaskItemEmbed _wmsTaskItemEmbedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WmsTaskItemEmbed();
  object.productId = reader.readString(offsets[0]);
  object.qtyDiminta = reader.readLong(offsets[1]);
  object.qtyDiproses = reader.readLong(offsets[2]);
  object.rackAsalId = reader.readStringOrNull(offsets[3]);
  object.rackTujuanId = reader.readString(offsets[4]);
  object.satuan = reader.readString(offsets[5]);
  return object;
}

P _wmsTaskItemEmbedDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension WmsTaskItemEmbedQueryFilter
    on QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QFilterCondition> {
  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  productIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  productIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'productId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  qtyDimintaEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyDiminta', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  qtyDiprosesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'qtyDiproses', value: value),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  qtyDiprosesGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'qtyDiproses',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  qtyDiprosesLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'qtyDiproses',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  qtyDiprosesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'qtyDiproses',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'rackAsalId'),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'rackAsalId'),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'rackAsalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'rackAsalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'rackAsalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'rackAsalId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'rackAsalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'rackAsalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'rackAsalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'rackAsalId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rackAsalId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackAsalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'rackAsalId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'rackTujuanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'rackTujuanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'rackTujuanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'rackTujuanId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'rackTujuanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'rackTujuanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'rackTujuanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'rackTujuanId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rackTujuanId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  rackTujuanIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'rackTujuanId', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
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

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  satuanIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'satuan', value: ''),
      );
    });
  }

  QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QAfterFilterCondition>
  satuanIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'satuan', value: ''),
      );
    });
  }
}

extension WmsTaskItemEmbedQueryObject
    on QueryBuilder<WmsTaskItemEmbed, WmsTaskItemEmbed, QFilterCondition> {}
