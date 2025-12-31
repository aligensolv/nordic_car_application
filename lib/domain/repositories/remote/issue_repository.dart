abstract class IssueRepository {
  Future<List> getAllVerifiedIssues();
  Future<List> getAllWaitingIssues();
  Future<List> getAllCurrentIssues();
  Future<List> getAllCompletedIssues();
}