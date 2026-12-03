import 'package:flutter/material.dart';

/// Pure-local UI state controller for Driver Operations, Trips, Wallet,
/// Fleet, Safety SOS, and Settings (D25-D51).
class DriverOperationsController extends ChangeNotifier {
  // Bottom Tab Index: 0=Home, 1=Orders, 2=Earnings, 3=Profile
  int _activeTabIndex = 0;
  int get activeTabIndex => _activeTabIndex;

  void setActiveTab(int index) {
    _activeTabIndex = index;
    notifyListeners();
  }

  // D25 / D26 Online Status & Route Filter
  bool isOnline = false;
  String activeCorridorFilter = 'Towards Whitefield Hub';

  void goOnline() {
    isOnline = true;
    notifyListeners();
  }

  void goOffline() {
    isOnline = false;
    notifyListeners();
  }

  void setCorridorFilter(String corridor) {
    activeCorridorFilter = corridor;
    notifyListeners();
  }

  // D27 Incoming Job Offer
  bool fareBreakdownExpanded = false;
  bool audioAlertEnabled = true;

  void toggleFareBreakdown() {
    fareBreakdownExpanded = !fareBreakdownExpanded;
    notifyListeners();
  }

  void toggleAudioAlert() {
    audioAlertEnabled = !audioAlertEnabled;
    notifyListeners();
  }

  // D29-D32 Active Trip & Handshake
  String shipperHandshakeOtp = '';
  String consigneePodOtp = '842';
  final Set<int> checkedInspectionItems = <int>{0, 1, 2, 3, 4};
  int loadedPhotosCount = 2;
  int podPhotosCount = 2;

  void toggleInspectionItem(int index) {
    if (checkedInspectionItems.contains(index)) {
      checkedInspectionItems.remove(index);
    } else {
      checkedInspectionItems.add(index);
    }
    notifyListeners();
  }

  void captureLoadPhoto() {
    loadedPhotosCount = loadedPhotosCount < 2 ? loadedPhotosCount + 1 : 2;
    notifyListeners();
  }

  void capturePodPhoto() {
    podPhotosCount = podPhotosCount < 2 ? podPhotosCount + 1 : 2;
    notifyListeners();
  }

  void updateConsigneeOtp(String otp) {
    consigneePodOtp = otp;
    notifyListeners();
  }

  // D34 Earnings Period
  String earningsPeriod = 'This Week';
  void setEarningsPeriod(String period) {
    earningsPeriod = period;
    notifyListeners();
  }

  // D35 Wallet Withdrawal
  double availableBalance = 4820.0;
  String selectedWithdrawalAmount = '2500';
  String settlementRail = 'Instant IMPS / UPI';
  bool payoutInitiated = false;

  void setWithdrawalAmount(String amount) {
    selectedWithdrawalAmount = amount;
    payoutInitiated = false;
    notifyListeners();
  }

  void setSettlementRail(String rail) {
    settlementRail = rail;
    notifyListeners();
  }

  void triggerWithdrawal() {
    payoutInitiated = true;
    notifyListeners();
  }

  // D36 Trip History Filter
  String tripHistoryFilter = 'All Trips';
  String tripSearchQuery = '';

  void setTripFilter(String filter) {
    tripHistoryFilter = filter;
    notifyListeners();
  }

  void setTripSearch(String query) {
    tripSearchQuery = query;
    notifyListeners();
  }

  // D40 / D46 Ratings Filter
  String complimentFilter = 'All Badges';
  void setComplimentFilter(String filter) {
    complimentFilter = filter;
    notifyListeners();
  }

  // D42 / D48 SOS Console
  String? selectedSosReason;
  bool silentPanicMode = false;
  bool sosTriggered = false;

  void selectSosReason(String reason) {
    selectedSosReason = reason;
    notifyListeners();
  }

  void toggleSilentPanic(bool val) {
    silentPanicMode = val;
    notifyListeners();
  }

  void triggerSos() {
    sosTriggered = true;
    notifyListeners();
  }

  void abortSos() {
    sosTriggered = false;
    notifyListeners();
  }

  // D43 / D44 Fleet & Vehicles
  int primaryVehicleIndex = 0;
  void switchPrimaryVehicle(int index) {
    primaryVehicleIndex = index;
    notifyListeners();
  }

  // D45 Documents Status Filter
  String docStatusFilter = 'All Documents';
  void setDocFilter(String filter) {
    docStatusFilter = filter;
    notifyListeners();
  }

  // D49 Notifications
  String notificationFilter = 'All';
  int unreadNotifications = 3;

  void setNotificationFilter(String filter) {
    notificationFilter = filter;
    notifyListeners();
  }

  void markAllNotificationsRead() {
    unreadNotifications = 0;
    notifyListeners();
  }

  // D51 Profile & Settings
  String preferredNavApp = 'Google Maps';
  bool floatingBubbleEnabled = true;
  bool idleAutoOffline = true;

  void setPreferredNav(String app) {
    preferredNavApp = app;
    notifyListeners();
  }

  void toggleFloatingBubble(bool val) {
    floatingBubbleEnabled = val;
    notifyListeners();
  }

  void toggleIdleAutoOffline(bool val) {
    idleAutoOffline = val;
    notifyListeners();
  }
}
