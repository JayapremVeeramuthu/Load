import 'package:flutter/material.dart';

/// Pure-local UI state controller for Driver Onboarding & KYC (D06-D21).
class DriverOnboardingController extends ChangeNotifier {
  // D06 Role Selection
  String _selectedRole = 'Owner-Driver';
  String get selectedRole => _selectedRole;

  String _inviteCode = 'FLT-8821';
  String get inviteCode => _inviteCode;

  bool _inviteCodeVerified = true;
  bool get inviteCodeVerified => _inviteCodeVerified;

  // D07 Permissions
  final Map<String, bool> _permissions = <String, bool>{
    'location': true,
    'notifications': false,
    'camera': false,
    'battery': false,
    'overlay': false,
  };

  bool isPermissionGranted(String key) => _permissions[key] ?? false;

  void grantPermission(String key) {
    _permissions[key] = true;
    notifyListeners();
  }

  void grantAllPermissions() {
    for (final k in _permissions.keys) {
      _permissions[k] = true;
    }
    notifyListeners();
  }

  void setRole(String role) {
    _selectedRole = role;
    notifyListeners();
  }

  void verifyInviteCode(String code) {
    _inviteCode = code.trim();
    _inviteCodeVerified = _inviteCode.length >= 4;
    notifyListeners();
  }

  // D08 Checklist step completion (steps 1..8)
  final Set<int> _completedSteps = <int>{1};

  bool isStepCompleted(int step) => _completedSteps.contains(step);
  int get completedStepCount => _completedSteps.length;

  void markStepCompleted(int step) {
    _completedSteps.add(step);
    notifyListeners();
  }

  // D09 Personal Details
  String fullName = 'Ravi Kumar';
  String guardianName = 'Mahesh Kumar';
  String dob = '14 / 05 / 1990';
  String gender = 'Male';
  String addressLine1 = '42, 4th Cross, Peenya 2nd Stage';
  String pincode = '560058';
  String cityState = 'Bengaluru, Karnataka';
  bool permanentSameAsCurrent = true;
  String emergencyName = 'Sunita Kumar';
  String emergencyRelation = 'Spouse';
  String emergencyPhone = '98451 22310';
  String experienceRange = '8+ Years (Executive Qualified)';
  final Set<String> knownLanguages = <String>{'English', 'Hindi', 'Kannada'};
  String referralCode = 'REF-BLR-204';

  void setGender(String val) {
    gender = val;
    notifyListeners();
  }

  void togglePermanentSame(bool val) {
    permanentSameAsCurrent = val;
    notifyListeners();
  }

  void setExperience(String val) {
    experienceRange = val;
    notifyListeners();
  }

  void toggleKnownLanguage(String lang) {
    if (knownLanguages.contains(lang)) {
      if (knownLanguages.length > 1) knownLanguages.remove(lang);
    } else {
      knownLanguages.add(lang);
    }
    notifyListeners();
  }

  // D10 Selfie Liveness
  bool selfieCaptured = false;
  int livenessPromptIndex = 0;

  void captureSelfie() {
    selfieCaptured = true;
    markStepCompleted(2);
    notifyListeners();
  }

  void resetSelfie() {
    selfieCaptured = false;
    livenessPromptIndex = (livenessPromptIndex + 1) % 3;
    notifyListeners();
  }

  // D11 Aadhaar & PAN
  bool digilockerVerified = false;
  bool aadhaarConsent = true;
  String aadhaarNumber = '4829 7710 9821';
  String panNumber = 'ABCPR4871D';

  void toggleAadhaarConsent(bool val) {
    aadhaarConsent = val;
    notifyListeners();
  }

  void verifyKycIdentity() {
    digilockerVerified = true;
    markStepCompleted(3);
    notifyListeners();
  }

  // D12 Driving Licence
  String dlNumber = 'KA04 20180049281';
  final Set<String> dlClasses = <String>{'LMV-TR (Light Goods)'};
  bool dlFrontCaptured = true;
  bool dlBackCaptured = false;

  void toggleDlClass(String cls) {
    if (dlClasses.contains(cls)) {
      if (dlClasses.length > 1) dlClasses.remove(cls);
    } else {
      dlClasses.add(cls);
    }
    notifyListeners();
  }

  void captureDlBack() {
    dlBackCaptured = true;
    markStepCompleted(4);
    notifyListeners();
  }

  // D13-D16 Vehicle Setup
  String rcPlateNumber = 'KA 01 AK 4829';
  bool rcFetched = true;
  bool differentOwner = false;
  String selectedVehicleClass = 'Mini Truck';
  String selectedBodyStyle = 'Open Body';
  String axleConfig = '4 Tyres (Single Axle)';
  String operatingPermit = 'State Wide Goods Permit';
  final Set<int> capturedVehiclePhotos = <int>{0, 1, 2, 3};
  bool insuranceRenewed = false;

  void fetchRc(String plate) {
    rcPlateNumber = plate.trim().isEmpty ? 'KA 01 AK 4829' : plate.trim();
    rcFetched = true;
    notifyListeners();
  }

  void setVehicleClass(String cls) {
    selectedVehicleClass = cls;
    notifyListeners();
  }

  void setBodyStyle(String style) {
    selectedBodyStyle = style;
    notifyListeners();
  }

  void setOperatingPermit(String permit) {
    operatingPermit = permit;
    notifyListeners();
  }

  void captureVehiclePhoto(int idx) {
    capturedVehiclePhotos.add(idx);
    if (capturedVehiclePhotos.length >= 6) {
      markStepCompleted(5);
    }
    notifyListeners();
  }

  void renewInsuranceDoc() {
    insuranceRenewed = true;
    markStepCompleted(6);
    notifyListeners();
  }

  // D17 Bank & Payout
  String accountHolder = 'RAVI KUMAR';
  String accountNumber = '50100394819214';
  String confirmAccountNumber = '50100394819214';
  String ifscCode = 'HDFC0001224';
  String upiId = 'ravikumar@okaxis';
  bool upiVerified = false;

  void verifyUpi() {
    upiVerified = true;
    notifyListeners();
  }

  // D18 Agreement
  bool agreementAccepted = true;
  bool signatureCaptured = true;

  void setAgreementAccepted(bool val) {
    agreementAccepted = val;
    notifyListeners();
  }

  // D20 Resubmission
  bool dlBackResubmitted = false;
  bool insuranceResubmitted = false;

  void resubmitDlBack() {
    dlBackResubmitted = true;
    notifyListeners();
  }

  void resubmitInsurance() {
    insuranceResubmitted = true;
    notifyListeners();
  }
}
