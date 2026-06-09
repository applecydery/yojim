import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';
import 'models/app_models.dart';
import 'screens/account_creation_screen.dart';
import 'screens/community_rules_screen.dart';
import 'screens/main_nav_screen.dart';
import 'screens/profile_setup_screen.dart';
import 'screens/school_picker_screen.dart';
import 'screens/welcome_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://poaickhxdyfgtwtvcjxt.supabase.co',
    anonKey: 'sb_publishable_J1K07PxfdiX2aF3cNZuUOA_u0cQiSAX',
  );
 
  runApp(const YojimApp());
}

class YojimApp extends StatelessWidget {
  const YojimApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yojim',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF05A00)),
      ),
      home: const YojimFlow(),
    );
  }
}

class YojimFlow extends StatefulWidget {
  const YojimFlow({super.key});

  @override
  State<YojimFlow> createState() => _YojimFlowState();
}

class _YojimFlowState extends State<YojimFlow> {
  final UserData _userData = UserData();
  Screen _screen = Screen.welcome;

  void _goTo(Screen screen) => setState(() => _screen = screen);

  @override
  Widget build(BuildContext context) {
    switch (_screen) {
      case Screen.welcome:
        return WelcomeScreen(onGetStarted: () => _goTo(Screen.schoolPicker));
      case Screen.schoolPicker:
        return SchoolPickerScreen(
          onBack: () => _goTo(Screen.welcome),
          onSelectSchool: () => _goTo(Screen.accountCreation),
        );
      case Screen.accountCreation:
        return AccountCreationScreen(
          onBack: () => _goTo(Screen.schoolPicker),
          onContinue: (data) {
            _userData.name = data.name;
            _userData.email = data.email;
            _userData.password = data.password;
            _goTo(Screen.profileSetup);
          },
        );
      case Screen.profileSetup:
        return ProfileSetupScreen(
          userData: _userData,
          onBack: () => _goTo(Screen.accountCreation),
          onContinue: (data) {
            _userData.gender = data.gender;
            _userData.snapchat = data.snapchat;
            _userData.instagram = data.instagram;
            _goTo(Screen.communityRules);
          },
        );
      case Screen.communityRules:
        return CommunityRulesScreen(
          onBack: () => _goTo(Screen.profileSetup),
          onAgree: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => MainNavScreen(userData: _userData)),
          ),
        );
    }
  }
}

enum Screen {
  welcome,
  schoolPicker,
  accountCreation,
  profileSetup,
  communityRules,
}
