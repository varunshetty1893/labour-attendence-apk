/// Authenticated contractor identity returned by [AuthRepository].
class AuthContractor {
  const AuthContractor({
    required this.id,
    required this.email,
    this.ownerName = '',
    this.businessName = 'PaintTrack',
  });

  final String id;
  final String email;
  final String ownerName;
  final String businessName;
}
