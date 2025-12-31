import 'package:car_app/data/repositories/remote/issue_repository_impl.dart';
import 'package:flutter/material.dart';

class IssueProvider extends ChangeNotifier {
  List verifiedIssues = [];
  List waitingIssues = [];
  List currentIssues = [];
  List completedIssues = [];

  bool loading = false;
  String? error;

  IssueRepositoryImpl _issueRepository = IssueRepositoryImpl();

  Future<void> getVerifiedIssues() async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      verifiedIssues = await _issueRepository.getAllVerifiedIssues();
      notifyListeners();
    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }

  Future<void> getWaitingIssues() async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      waitingIssues = await _issueRepository.getAllWaitingIssues();
      notifyListeners();
    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }

  Future<void> getCurrentIssues() async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      currentIssues = await _issueRepository.getAllCurrentIssues();
      notifyListeners();
    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }

  Future<void> getCompletedIssues() async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      completedIssues = await _issueRepository.getAllCompletedIssues();
      notifyListeners();

    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }
}
