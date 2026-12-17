import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'contract/services.dart';
import 'firebase_options.dart';
import 'services/firebase_auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final auth = FirebaseAuthService();
  final api = _StubDoctorApi();
  final store = _StubAppointmentStore();

  runApp(MediBookApp(auth: auth, api: api, store: store));
}

// Temporary stubs until HttpDoctorApi and SqliteAppointmentStore are ready.
class _StubDoctorApi implements DoctorApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubAppointmentStore implements AppointmentStore {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
