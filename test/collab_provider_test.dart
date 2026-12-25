import 'package:flutter_test/flutter_test.dart';
import 'package:teamcollab/models/team.dart';
import 'package:teamcollab/models/member.dart';
import 'package:teamcollab/models/contribution.dart';
import 'package:teamcollab/providers/collab_provider.dart';

void main() {
  late CollabProvider store;
  final date = DateTime(2026, 12, 20);
  Contribution create(String id, String memberId, ContributionStatus status, {String teamId = 't1'}) =>
    Contribution(id: id, teamId: teamId, memberId: memberId, title: 'Test',
      date: date, dueDate: date.add(const Duration(days: 2)), status: status);
  setUp(() {
    store = CollabProvider(demo: false);
    store.saveTeam(const Team(id: 't1', name: 'Studio', project: 'Mobile'));
    store.saveTeam(const Team(id: 't2', name: 'Lab', project: 'Web'));
    store.saveMember(const Member(id: 'm1', teamId: 't1', name: 'Sara', role: 'Designer'));
    store.saveMember(const Member(id: 'm2', teamId: 't1', name: 'Yassine', role: 'Développeur'));
    store.saveMember(const Member(id: 'm3', teamId: 't2', name: 'Inès', role: 'Développeuse'));
  });
  test('Une contribution sans membre valide est refusée', () {
    expect(store.saveContribution(create('c1', 'inconnu', ContributionStatus.aFaire)), isNotNull);
    expect(store.saveContribution(create('c1', 'm3', ContributionStatus.aFaire)), isNotNull);
    expect(store.contributions, isEmpty);
  });
  test('Les filtres membre et statut se cumulent', () {
    store.saveContribution(create('c1', 'm1', ContributionStatus.aFaire));
    store.saveContribution(create('c2', 'm1', ContributionStatus.terminee));
    store.saveContribution(create('c3', 'm2', ContributionStatus.aFaire));
    expect(store.filtered(memberId: 'm1', status: ContributionStatus.aFaire).single.id, 'c1');
  });
  test('Le changement de statut met à jour les compteurs et notifie', () {
    final c = create('c1', 'm1', ContributionStatus.aFaire);
    store.saveContribution(c);
    int notifications = 0;
    store.addListener(() => notifications++);
    expect(store.changeStatus(c, ContributionStatus.terminee), isNull);
    expect(store.count(ContributionStatus.aFaire), 0);
    expect(store.count(ContributionStatus.terminee), 1);
    expect(notifications, 1);
  });
  test('Retrait bloqué jusqu’à réaffectation', () {
    store.saveContribution(create('c1', 'm1', ContributionStatus.aFaire));
    expect(store.removeMember('m1'), isNotNull);
    store.saveContribution(create('c1', 'm2', ContributionStatus.aFaire));
    expect(store.removeMember('m1'), isNull);
    expect(store.memberById('m1'), isNull);
  });
  test('Le formulaire refuse une échéance antérieure à la création', () {
    expect(store.saveContribution(Contribution(id: 'c1', teamId: 't1', memberId: 'm1',
      title: 'Test', date: date, dueDate: date.subtract(const Duration(days: 1)),
      status: ContributionStatus.aFaire)), isNotNull);
  });
  test('Équipe modifiable et membre ajoutable', () {
    expect(store.saveTeam(const Team(id: 't1', name: 'Studio 2', project: 'Mobile')), isNull);
    expect(store.teamById('t1')?.name, 'Studio 2');
    expect(store.saveMember(const Member(id: 'm4', teamId: 't1', name: 'Amine', role: 'Testeur')), isNull);
    expect(store.membersOf('t1').length, 3);
  });
}
