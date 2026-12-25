enum ContributionStatus {
  aFaire('À faire'), enCours('En cours'), terminee('Terminée');
  final String label;
  const ContributionStatus(this.label);
}

class Contribution {
  final String id;
  final String teamId;
  final String memberId;
  final String title;
  final DateTime date;
  final DateTime dueDate;
  final ContributionStatus status;
  const Contribution({required this.id, required this.teamId,
    required this.memberId, required this.title, required this.date,
    required this.dueDate, required this.status});
}
