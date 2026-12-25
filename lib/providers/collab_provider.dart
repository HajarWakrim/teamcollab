import 'package:flutter/foundation.dart';
import '../data/demo_data.dart';
import '../models/team.dart';
import '../models/member.dart';
import '../models/contribution.dart';

class CollabProvider extends ChangeNotifier {
  final List<Team> _teams;
  final List<Member> _members;
  final List<Contribution> _contributions;
  int _next = 0;

  CollabProvider({bool demo = true})
      : _teams = demo ? List.of(DemoData.teams) : [],
        _members = demo ? List.of(DemoData.members) : [],
        _contributions = demo ? DemoData.contributions() : [];

  List<Team> get teams => List.unmodifiable(_teams);
  List<Member> get members => List.unmodifiable(_members);
  List<Contribution> get contributions => List.unmodifiable(_contributions);
  String newId() => 'nouveau-${_next++}';

  List<Member> membersOf(String teamId) =>
      _members.where((m) => m.teamId == teamId).toList();
  Team? teamById(String id) {
    for (final t in _teams) { if (t.id == id) return t; }
    return null;
  }
  Member? memberById(String id) {
    for (final m in _members) { if (m.id == id) return m; }
    return null;
  }
  int count(ContributionStatus status) =>
      _contributions.where((c) => c.status == status).length;
  List<Contribution> filtered({String? memberId, ContributionStatus? status,
    String? teamId}) {
    return _contributions.where((c) =>
        (memberId == null || c.memberId == memberId) &&
        (status == null || c.status == status) &&
        (teamId == null || c.teamId == teamId)).toList();
  }

  String? saveTeam(Team team) {
    if (team.name.trim().isEmpty || team.project.trim().isEmpty) {
      return 'Renseignez le nom et le projet.';
    }
    final index = _teams.indexWhere((t) => t.id == team.id);
    if (index == -1) { _teams.add(team); } else { _teams[index] = team; }
    notifyListeners();
    return null;
  }
  String? saveMember(Member member) {
    if (teamById(member.teamId) == null || member.name.trim().isEmpty ||
        member.role.trim().isEmpty) {
      return 'Équipe, nom et rôle valides obligatoires.';
    }
    final index = _members.indexWhere((m) => m.id == member.id);
    if (index != -1 && _members[index].teamId != member.teamId) {
      return 'Le transfert entre équipes n’est pas autorisé.';
    }
    if (index == -1) { _members.add(member); } else { _members[index] = member; }
    notifyListeners();
    return null;
  }
  String? removeMember(String id) {
    if (_contributions.any((c) => c.memberId == id)) {
      return 'Réaffectez ses contributions avant de retirer ce membre.';
    }
    _members.removeWhere((m) => m.id == id);
    notifyListeners();
    return null;
  }
  String? saveContribution(Contribution contribution) {
    final member = memberById(contribution.memberId);
    if (teamById(contribution.teamId) == null || member == null ||
        member.teamId != contribution.teamId) {
      return 'Choisissez un membre valide de cette équipe.';
    }
    if (contribution.title.trim().isEmpty) return 'Indiquez un titre.';
    if (contribution.dueDate.isBefore(contribution.date)) {
      return 'L’échéance doit être égale ou postérieure à la date de création.';
    }
    final index = _contributions.indexWhere((c) => c.id == contribution.id);
    if (index == -1) {
      _contributions.add(contribution);
    } else {
      _contributions[index] = contribution;
    }
    notifyListeners();
    return null;
  }
  String? changeStatus(Contribution c, ContributionStatus status) =>
      saveContribution(Contribution(id: c.id, teamId: c.teamId,
        memberId: c.memberId, title: c.title, date: c.date,
        dueDate: c.dueDate, status: status));
}
