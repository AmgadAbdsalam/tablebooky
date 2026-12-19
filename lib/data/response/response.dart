import 'package:json_annotation/json_annotation.dart';
part 'response.g.dart';

@JsonSerializable()
class BaseResponse {
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
}
@JsonSerializable()
class RestaurantDataResponse{
  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'address')
  String? address;

  @JsonKey(name: 'available')
  String? available;

  @JsonKey(name: 'dates')
  List<String>? dates;

  RestaurantDataResponse(this.title, this.address, this.available, this.dates);

  // toJson
  Map<String, dynamic> toJson() => _$RestaurantDataResponseToJson(this);

//fromJson
  factory RestaurantDataResponse.fromJson(Map<String, dynamic> json) =>
      _$RestaurantDataResponseFromJson (json);
}
@JsonSerializable()
class HomeDataResponse extends BaseResponse{
  @JsonKey(name: 'data')
  List<RestaurantDataResponse>? data;
  HomeDataResponse(this.data);
  // toJson
  Map<String, dynamic> toJson() =>_$HomeDataResponseToJson(this);

//fromJson
  factory HomeDataResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeDataResponseFromJson(json);

}

