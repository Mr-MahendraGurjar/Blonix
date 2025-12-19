// lib/models/device_model.dart

class Device {
  final String id;
  final String name;
  final String time;
  final String location;
  final String ipAddress;
  final bool isCurrent;

  Device({
    required this.id,
    required this.name,
    required this.time,
    required this.location,
    required this.ipAddress,
    required this.isCurrent,
  });

  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      ipAddress: json['ipAddress']?.toString() ?? '',
      isCurrent: json['isCurrent'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'time': time,
      'location': location,
      'ipAddress': ipAddress,
      'isCurrent': isCurrent,
    };
  }

  Device copyWith({
    String? id,
    String? name,
    String? time,
    String? location,
    String? ipAddress,
    bool? isCurrent,
  }) {
    return Device(
      id: id ?? this.id,
      name: name ?? this.name,
      time: time ?? this.time,
      location: location ?? this.location,
      ipAddress: ipAddress ?? this.ipAddress,
      isCurrent: isCurrent ?? this.isCurrent,
    );
  }
}

class DeviceState {
  final List<Device> devices;
  final bool isLoading;
  final String? error;

  DeviceState({required this.devices, this.isLoading = false, this.error});

  DeviceState copyWith({
    List<Device>? devices,
    bool? isLoading,
    String? error,
  }) {
    return DeviceState(
      devices: devices ?? this.devices,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}
