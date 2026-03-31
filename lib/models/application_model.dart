class ApplicantModel {
  final String id;
  final String name;
  final String initials;
  final String? avatarUrl;
  final double distanceMiles;
  final List<String> skills;
  final DateTime appliedAt;
  final bool isNew;
  bool isShortlisted;
  bool isMessaged;

  ApplicantModel({
    required this.id,
    required this.name,
    required this.initials,
    this.avatarUrl,
    required this.distanceMiles,
    required this.skills,
    required this.appliedAt,
    this.isNew = false,
    this.isShortlisted = false,
    this.isMessaged = false,
  });
}
