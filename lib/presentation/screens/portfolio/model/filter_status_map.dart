class StatusMap {
  List<String> failed;
  List<String> success;
  List<String> processing;
  List<String> pending;

  StatusMap({
    required this.failed,
    required this.success,
    required this.processing,
    required this.pending,
  });

  // Initialize from a map
  factory StatusMap.fromMap(Map<String, List<String>> map) {
    return StatusMap(
      failed: map['failed'] ?? [],
      success: map['success'] ?? [],
      processing: map['processing'] ?? [],
      pending: map['pending'] ?? [],
    );
  }

  // Convert to a map
  Map<String, List<String>> toMap() {
    return {
      'failed': failed,
      'success': success,
      'processing': processing,
      'pending': pending,
    };
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'failed': failed,
      'success': success,
      'processing': processing,
      'pending': pending,
    };
  }

  // Initialize from JSON
  factory StatusMap.fromJson(Map<String, dynamic> json) {
    return StatusMap(
      failed: List<String>.from(json['failed'] ?? []),
      success: List<String>.from(json['success'] ?? []),
      processing: List<String>.from(json['processing'] ?? []),
      pending: List<String>.from(json['pending'] ?? []),
    );
  }
}
