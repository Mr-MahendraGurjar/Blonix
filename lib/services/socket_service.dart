import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:shared_preferences/shared_preferences.dart';

/// Production-level Socket.IO Service with automatic reconnection,
/// error handling, and connection management
class SocketService {
  // Singleton pattern
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  // Socket instance
  IO.Socket? _socket;
  
  // Connection state
  bool _isConnected = false;
  bool _isConnecting = false;
  bool _shouldReconnect = true;
  
  // Authentication token
  String? _authToken;
  
  // Reconnection parameters
  static const int _maxReconnectAttempts = 5;
  static const Duration _initialReconnectDelay = Duration(seconds: 1);
  static const Duration _maxReconnectDelay = Duration(seconds: 30);
  int _reconnectAttempts = 0;
  Timer? _reconnectTimer;
  
  // Socket URL
  static const String _socketUrl = 'https://api.blonix.io';
  
  // Event callbacks
  final Map<String, List<Function>> _eventCallbacks = {};
  
  // Connection status listeners
  final List<Function(bool)> _connectionStatusListeners = [];
  
  // Debug mode for logging all events (disabled in release mode for performance)
  bool _debugMode = kDebugMode;
  
  // Getters
  bool get isConnected => _isConnected;
  bool get isConnecting => _isConnecting;
  IO.Socket? get socket => _socket;
  bool get debugMode => _debugMode;

  /// Initialize socket connection with authentication token
  Future<void> connect({String? token}) async {
    if (_isConnected || _isConnecting) {
      debugPrint('🔌 [Socket] Already connected or connecting');
      return;
    }

    _isConnecting = true;
    
    // Get token from SharedPreferences if not provided
    if (token == null) {
      final prefs = await SharedPreferences.getInstance();
      token = prefs.getString('token');
    }
    
    _authToken = token;

    if (_authToken == null || _authToken!.isEmpty) {
      debugPrint('⚠️ [Socket] No authentication token available');
      _isConnecting = false;
      return;
    }

    debugPrint('🔌 [Socket] Initializing connection to $_socketUrl');

    try {
      // Configure socket options
      _socket = IO.io(
        _socketUrl,
        IO.OptionBuilder()
            .setTransports(['websocket']) // Use WebSocket transport only
            .enableAutoConnect() // Enable auto connection
            .enableReconnection() // Enable reconnection
            .setReconnectionAttempts(_maxReconnectAttempts)
            .setReconnectionDelay(1000) // 1 second
            .setReconnectionDelayMax(30000) // 30 seconds max
            .setTimeout(20000) // 20 seconds timeout
            .setExtraHeaders({
              'Authorization': 'Bearer $_authToken',
              'Cookie': 'blonixcard-token=$_authToken',
            })
            .build(),
      );

      _setupSocketListeners();
      
      // Connect manually if auto-connect is disabled
      if (!_socket!.connected) {
        _socket!.connect();
      }
    } catch (e) {
      debugPrint('❌ [Socket] Connection error: $e');
      _isConnecting = false;
      _handleReconnection();
    }
  }

  /// Setup all socket event listeners
  void _setupSocketListeners() {
    if (_socket == null) return;

    // Connection successful
    _socket!.onConnect((_) {
      debugPrint('✅ [Socket] Connected successfully');
      _isConnected = true;
      _isConnecting = false;
      _reconnectAttempts = 0;
      _cancelReconnectTimer();
      _notifyConnectionListeners(true);
      
      // Emit authentication if needed
      _authenticate();
    });

    // Connection error
    _socket!.onConnectError((error) {
      debugPrint('❌ [Socket] Connection error: $error');
      _isConnected = false;
      _isConnecting = false;
      _notifyConnectionListeners(false);
      _handleReconnection();
    });

    // Disconnection
    _socket!.onDisconnect((reason) {
      debugPrint('⚠️ [Socket] Disconnected: $reason');
      _isConnected = false;
      _isConnecting = false;
      _notifyConnectionListeners(false);
      
      // Only reconnect if it's not a manual disconnect
      if (reason != 'io client disconnect' && _shouldReconnect) {
        _handleReconnection();
      }
    });

    // Reconnection attempt
    _socket!.onReconnectAttempt((attempt) {
      debugPrint('🔄 [Socket] Reconnection attempt: $attempt');
    });

    // Reconnection success
    _socket!.onReconnect((_) {
      debugPrint('✅ [Socket] Reconnected successfully');
      _reconnectAttempts = 0;
      _authenticate();
    });

    // Reconnection error
    _socket!.onReconnectError((error) {
      debugPrint('❌ [Socket] Reconnection error: $error');
    });

    // Reconnection failed
    _socket!.onReconnectFailed((_) {
      debugPrint('❌ [Socket] Reconnection failed after max attempts');
      _handleReconnection();
    });

    // General error handler
    _socket!.onError((error) {
      debugPrint('❌ [Socket] Error: $error');
    });

    // Setup catch-all event listener for debugging
    if (_debugMode) {
      _setupDebugEventListeners();
    }

    // 3DS Verification event
    _socket!.on('3ds_verification_required', (data) {
      debugPrint('🔐 [Socket] 3DS Verification Required: $data');
      _notifyEventListeners('3ds_verification_required', data);
    });
  }

  /// Setup debug event listeners to log all incoming events
  void _setupDebugEventListeners() {
    if (_socket == null) return;

    // List of common Socket.IO events to monitor
    final commonEvents = [
      'connect',
      'disconnect',
      'connect_error',
      'connect_timeout',
      'error',
      'reconnect',
      'reconnect_attempt',
      'reconnect_failed',
      'reconnect_error',
      'reconnecting',
      'ping',
      'pong',
    ];

    // Listen to common events
    for (final event in commonEvents) {
      _socket!.on(event, (data) {
        if (_debugMode) {
          debugPrint('📡 [Socket Event] $event: $data');
        }
      });
    }

    // Catch-all for custom events
    // Note: Socket.IO doesn't have a built-in catch-all, so we listen to known custom events
    final customEvents = [
      '3ds_verification_required',
      'transaction_update',
      'card_status_change',
      'notification',
      'message',
      'data',
      'update',
      'status',
      'alert',
      'payment_status',
      'card_limit_update',
      'kyc_status_update',
    ];

    for (final event in customEvents) {
      _socket!.on(event, (data) {
        if (_debugMode) {
          debugPrint('📨 [Socket Custom Event] $event: $data');
        }
      });
    }
  }

  /// Authenticate with the server after connection
  void _authenticate() {
    if (_socket != null && _isConnected && _authToken != null) {
      debugPrint('🔐 [Socket] Authenticating with token');
      _socket!.emit('authenticate', {'token': _authToken});
    }
  }

  /// Handle reconnection with exponential backoff
  void _handleReconnection() {
    if (!_shouldReconnect) {
      debugPrint('🔌 [Socket] Reconnection disabled');
      return;
    }

    if (_reconnectAttempts >= _maxReconnectAttempts) {
      debugPrint('❌ [Socket] Max reconnection attempts reached');
      _reconnectAttempts = 0;
      
      // Wait longer before resetting attempts
      _reconnectTimer = Timer(const Duration(minutes: 1), () {
        debugPrint('🔄 [Socket] Resetting reconnection attempts');
        _reconnectAttempts = 0;
        _handleReconnection();
      });
      return;
    }

    // Calculate delay with exponential backoff
    final delay = _calculateReconnectDelay();
    _reconnectAttempts++;

    debugPrint(
      '🔄 [Socket] Attempting reconnection $_reconnectAttempts/$_maxReconnectAttempts in ${delay.inSeconds}s',
    );

    _reconnectTimer = Timer(delay, () {
      if (_shouldReconnect && !_isConnected && !_isConnecting) {
        connect(token: _authToken);
      }
    });
  }

  /// Calculate reconnection delay with exponential backoff
  Duration _calculateReconnectDelay() {
    // Ensure we don't have negative exponent (when _reconnectAttempts is 0)
    final exponent = _reconnectAttempts > 0 ? _reconnectAttempts - 1 : 0;
    final exponentialDelay = _initialReconnectDelay * (1 << exponent);
    
    if (exponentialDelay > _maxReconnectDelay) {
      return _maxReconnectDelay;
    }
    
    return exponentialDelay;
  }

  /// Cancel reconnection timer
  void _cancelReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }

  /// Listen to a specific event
  void on(String event, Function callback) {
    if (!_eventCallbacks.containsKey(event)) {
      _eventCallbacks[event] = [];
    }
    _eventCallbacks[event]!.add(callback);
    debugPrint('📡 [Socket] Registered listener for event: $event');
  }

  /// Remove a specific event listener
  void off(String event, [Function? callback]) {
    if (callback == null) {
      _eventCallbacks.remove(event);
      debugPrint('📡 [Socket] Removed all listeners for event: $event');
    } else {
      _eventCallbacks[event]?.remove(callback);
      debugPrint('📡 [Socket] Removed specific listener for event: $event');
    }
  }

  /// Notify event listeners
  void _notifyEventListeners(String event, dynamic data) {
    final callbacks = _eventCallbacks[event];
    if (callbacks != null) {
      for (final callback in callbacks) {
        try {
          callback(data);
        } catch (e) {
          debugPrint('❌ [Socket] Error in event callback: $e');
        }
      }
    }
  }

  /// Add connection status listener
  void addConnectionListener(Function(bool) listener) {
    _connectionStatusListeners.add(listener);
  }

  /// Remove connection status listener
  void removeConnectionListener(Function(bool) listener) {
    _connectionStatusListeners.remove(listener);
  }

  /// Notify connection status listeners
  void _notifyConnectionListeners(bool isConnected) {
    for (final listener in _connectionStatusListeners) {
      try {
        listener(isConnected);
      } catch (e) {
        debugPrint('❌ [Socket] Error in connection listener: $e');
      }
    }
  }

  /// Emit an event to the server
  void emit(String event, [dynamic data]) {
    if (_socket != null && _isConnected) {
      _socket!.emit(event, data);
      debugPrint('📤 [Socket] Emitted event: $event');
    } else {
      debugPrint('⚠️ [Socket] Cannot emit event - not connected');
    }
  }

  /// Disconnect from socket
  void disconnect() {
    debugPrint('🔌 [Socket] Disconnecting...');
    _shouldReconnect = false;
    _cancelReconnectTimer();
    
    if (_socket != null) {
      _socket!.disconnect();
      _socket!.dispose();
      _socket = null;
    }
    
    _isConnected = false;
    _isConnecting = false;
    _reconnectAttempts = 0;
    _notifyConnectionListeners(false);
    
    debugPrint('✅ [Socket] Disconnected');
  }

  /// Reconnect with new token
  Future<void> reconnectWithToken(String token) async {
    debugPrint('🔄 [Socket] Reconnecting with new token');
    disconnect();
    _shouldReconnect = true;
    await Future.delayed(const Duration(milliseconds: 500));
    await connect(token: token);
  }

  /// Clear all event listeners
  void clearAllListeners() {
    _eventCallbacks.clear();
    _connectionStatusListeners.clear();
    debugPrint('🗑️ [Socket] Cleared all listeners');
  }

  /// Enable or disable debug mode
  void setDebugMode(bool enabled) {
    _debugMode = enabled;
    debugPrint('🐛 [Socket] Debug mode ${enabled ? "enabled" : "disabled"}');
  }

  /// Print all registered event listeners
  void printRegisteredEvents() {
    debugPrint('📋 [Socket] Registered Events:');
    if (_eventCallbacks.isEmpty) {
      debugPrint('   No events registered');
    } else {
      _eventCallbacks.forEach((event, callbacks) {
        debugPrint('   - $event (${callbacks.length} listener${callbacks.length > 1 ? 's' : ''})');
      });
    }
  }

  /// Print connection status
  void printStatus() {
    debugPrint('📊 [Socket] Status Report:');
    debugPrint('   Connected: $_isConnected');
    debugPrint('   Connecting: $_isConnecting');
    debugPrint('   Reconnect Attempts: $_reconnectAttempts/$_maxReconnectAttempts');
    debugPrint('   Debug Mode: $_debugMode');
    debugPrint('   Event Listeners: ${_eventCallbacks.length}');
    debugPrint('   Connection Listeners: ${_connectionStatusListeners.length}');
  }

  /// Dispose the socket service
  void dispose() {
    clearAllListeners();
    disconnect();
    debugPrint('🗑️ [Socket] Service disposed');
  }
}
