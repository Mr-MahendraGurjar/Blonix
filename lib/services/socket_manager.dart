import 'package:blonix/models/three_ds_model.dart';
import 'package:blonix/services/socket_service.dart';
import 'package:flutter/foundation.dart';

/// Socket Manager to handle socket initialization and event management
class SocketManager {
  // Singleton pattern
  static final SocketManager _instance = SocketManager._internal();
  factory SocketManager() => _instance;
  SocketManager._internal();

  final SocketService _socketService = SocketService();
  Function(ThreeDSModel)? _on3DSVerificationRequired;

  /// Initialize socket connection with authentication token
  Future<void> initialize(String token) async {
    try {
      debugPrint('🚀 [Socket Manager] Initializing socket with token');
      
      // Connect to socket
      await _socketService.connect(token: token);
      
      // Setup event listeners
      _setupEventListeners();
      
      debugPrint('✅ [Socket Manager] Socket initialized successfully');
    } catch (e) {
      debugPrint('❌ [Socket Manager] Failed to initialize socket: $e');
    }
  }

  /// Setup event listeners for socket events
  void _setupEventListeners() {
    // Listen for 3DS verification events
    _socketService.on('3ds_verification_required', (data) {
      debugPrint('🔐 [Socket Manager] Received 3DS verification event');
      
      try {
        final verification = ThreeDSModel.fromJson(data);
        
        // Trigger callback if registered
        if (_on3DSVerificationRequired != null) {
          _on3DSVerificationRequired!(verification);
        }
      } catch (e) {
        debugPrint('❌ [Socket Manager] Error parsing 3DS verification: $e');
      }
    });
  }

  /// Register callback for 3DS verification events
  void onThreeDSVerificationRequired(Function(ThreeDSModel) callback) {
    _on3DSVerificationRequired = callback;
  }

  /// Check if socket is connected
  bool get isConnected => _socketService.isConnected;

  /// Reconnect with new token
  Future<void> reconnect(String token) async {
    try {
      debugPrint('🔄 [Socket Manager] Reconnecting socket');
      await _socketService.reconnectWithToken(token);
      _setupEventListeners();
    } catch (e) {
      debugPrint('❌ [Socket Manager] Failed to reconnect socket: $e');
    }
  }

  /// Disconnect socket
  void disconnect() {
    debugPrint('🔌 [Socket Manager] Disconnecting socket');
    _socketService.disconnect();
    _on3DSVerificationRequired = null;
  }

  /// Dispose socket manager
  void dispose() {
    debugPrint('🗑️ [Socket Manager] Disposing socket manager');
    _socketService.dispose();
    _on3DSVerificationRequired = null;
  }
}
