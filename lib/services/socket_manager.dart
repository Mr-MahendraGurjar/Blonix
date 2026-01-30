import 'package:blonix/models/three_ds_model.dart';
import 'package:blonix/services/socket_service.dart';
import 'package:flutter/foundation.dart';

/// Socket Manager to handle socket initialization and event management
/// 
/// NOTE: This class is mostly deprecated in favor of direct SocketService usage
/// in main.dart. The 3DS event handling is done in MyApp._setupSocketListener()
/// to have proper access to provider context and navigation.
/// 
/// If you use this class, be aware that it adds ANOTHER listener for 3DS events,
/// which was causing the duplicate screen issue. The listener setup has been
/// made idempotent to prevent this.
class SocketManager {
  // Singleton pattern
  static final SocketManager _instance = SocketManager._internal();
  factory SocketManager() => _instance;
  
  SocketManager._internal() {
    // Initialize callback reference in constructor
    _socket3DSCallback = _handleSocket3DSEvent;
  }

  final SocketService _socketService = SocketService();
  Function(ThreeDSModel)? _on3DSVerificationRequired;
  
  // Track if listeners are setup to prevent duplicates
  bool _listenersSetup = false;
  
  // Store callback reference for duplicate checking
  late final Function _socket3DSCallback;

  /// Initialize socket connection with authentication token
  Future<void> initialize(String token) async {
    try {
      debugPrint('🚀 [Socket Manager] Initializing socket with token');
      
      // Connect to socket
      await _socketService.connect(token: token);
      
      // Setup event listeners (idempotent - won't add duplicates)
      _setupEventListeners();
      
      debugPrint('✅ [Socket Manager] Socket initialized successfully');
    } catch (e) {
      debugPrint('❌ [Socket Manager] Failed to initialize socket: $e');
    }
  }
  
  /// Internal handler for 3DS socket events
  void _handleSocket3DSEvent(dynamic data) {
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
  }

  /// Setup event listeners for socket events
  /// This method is now idempotent - calling it multiple times won't add duplicate listeners
  void _setupEventListeners() {
    // Prevent duplicate listener registration
    if (_listenersSetup) {
      debugPrint('⚠️ [Socket Manager] Listeners already setup, skipping');
      return;
    }
    _listenersSetup = true;
    
    // Listen for 3DS verification events using stored callback reference
    // The SocketService.on() method also checks for duplicates
    _socketService.on('3ds_verification_required', _socket3DSCallback);
    debugPrint('✅ [Socket Manager] Event listeners setup complete');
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
      // Note: We don't call _setupEventListeners() here anymore because:
      // 1. SocketService preserves _eventCallbacks across reconnects
      // 2. The stored callback reference will still work
      // 3. This was causing duplicate listeners before
    } catch (e) {
      debugPrint('❌ [Socket Manager] Failed to reconnect socket: $e');
    }
  }

  /// Disconnect socket
  void disconnect() {
    debugPrint('🔌 [Socket Manager] Disconnecting socket');
    _socketService.disconnect();
    _on3DSVerificationRequired = null;
    _listenersSetup = false; // Reset so listeners can be setup again
  }

  /// Dispose socket manager
  void dispose() {
    debugPrint('🗑️ [Socket Manager] Disposing socket manager');
    _socketService.off('3ds_verification_required', _socket3DSCallback);
    _socketService.dispose();
    _on3DSVerificationRequired = null;
    _listenersSetup = false;
  }
}
