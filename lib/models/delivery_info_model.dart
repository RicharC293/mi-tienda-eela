class DeliveryInfoModel {
  final String name;
  final String email;
  final String direccion;
  final String ciudad;
  final int metodoPago;

  const DeliveryInfoModel({
    required this.name,
    required this.email,
    required this.direccion,
    required this.ciudad,
    required this.metodoPago,
  });

  factory DeliveryInfoModel.fromJson(Map<String, dynamic> json) {
    return DeliveryInfoModel(
      name: json['name'] as String,
      email: json['email'] as String,
      direccion: json['direccion'] as String,
      ciudad: json['ciudad'] as String,
      metodoPago: json['metodo_pago'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'direccion': direccion,
      'ciudad': ciudad,
      'metodo_pago': metodoPago,
    };
  }

  DeliveryInfoModel copyWith({
    String? name,
    String? email,
    String? direccion,
    String? ciudad,
    int? metodoPago,
  }) {
    return DeliveryInfoModel(
      name: name ?? this.name,
      email: email ?? this.email,
      direccion: direccion ?? this.direccion,
      ciudad: ciudad ?? this.ciudad,
      metodoPago: metodoPago ?? this.metodoPago,
    );
  }
}
