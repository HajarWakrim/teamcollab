import '../models/team.dart';
import '../models/member.dart';
import '../models/contribution.dart';

// Membres du groupe et exemples de contributions pour la démonstration.
class DemoData {
  static const teams = [
    Team(id: 't1', name: 'Studio Pixel', project: 'Application mobile'),
    Team(id: 't2', name: 'Core Lab', project: 'Plateforme web'),
  ];
  static const members = [
    Member(id: 'm1', teamId: 't1', name: 'Malak Kamel', role: 'Équipes et membres'),
    Member(id: 'm2', teamId: 't1', name: 'Hajar Wakrim', role: 'Architecture et navigation'),
    Member(id: 'm5', teamId: 't1', name: 'Ezzaher Firdaousse', role: 'Formulaires et validations'),
    Member(id: 'm3', teamId: 't2', name: 'Ourahou Fatima Zahrae', role: 'Modèles Dart et documentation'),
    Member(id: 'm4', teamId: 't2', name: 'Daraa Abir', role: 'Accueil et échéances'),
    Member(id: 'm6', teamId: 't2', name: 'Fatima Zahra Nadi', role: 'Historique et filtres'),
  ];
  static List<Contribution> contributions() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return [
      Contribution(id: 'c1', teamId: 't1', memberId: 'm1', title: 'Liste des équipes', date: today.subtract(const Duration(days: 4)), dueDate: today.add(const Duration(days: 1)), status: ContributionStatus.terminee),
      Contribution(id: 'c2', teamId: 't1', memberId: 'm2', title: 'Intégration de la navigation', date: today.subtract(const Duration(days: 2)), dueDate: today.add(const Duration(days: 3)), status: ContributionStatus.enCours),
      Contribution(id: 'c3', teamId: 't2', memberId: 'm3', title: 'Structure des données', date: today.subtract(const Duration(days: 1)), dueDate: today.add(const Duration(days: 5)), status: ContributionStatus.enCours),
      Contribution(id: 'c4', teamId: 't2', memberId: 'm4', title: 'Préparation de la démonstration', date: today, dueDate: today.add(const Duration(days: 7)), status: ContributionStatus.aFaire),
      Contribution(id: 'c5', teamId: 't1', memberId: 'm5', title: 'Validation du formulaire de contribution', date: today, dueDate: today.add(const Duration(days: 2)), status: ContributionStatus.enCours),
      Contribution(id: 'c6', teamId: 't2', memberId: 'm6', title: 'Filtres de l’historique par membre et statut', date: today, dueDate: today.add(const Duration(days: 4)), status: ContributionStatus.aFaire),
    ];
  }
}
