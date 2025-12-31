import 'dart:convert';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:car_app/core/utils/logger.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:car_app/presentation/providers/complaints_provider.dart';
import 'package:car_app/presentation/providers/issue_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/helpers/theme_helper.dart';
import 'data/repositories/local/cache_repository_impl.dart';
import 'presentation/screens/machine_issue.dart';
import 'presentation/screens/splash_screen.dart';

late AndroidNotificationChannel channel;
late AndroidNotificationChannel customIssueChannel;
late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

bool isFlutterLocalNotificationsInitialized = false;

@pragma('vm:entry-point')
void onDidReceiveNotificationResponse(
      NotificationResponse notificationResponse) {
    if (notificationResponse.payload != null) {
      print(notificationResponse.payload);
      if(notificationResponse.payload == "issue_payload"){
        if(navigatorKey.currentState != null){
          Navigator.of(navigatorKey.currentState!.context)
              .push(MaterialPageRoute(builder: (context) => MachineIssue(initialIndex: 2,)));
        }
      }
    }
  }

  @pragma('vm:entry-point')
  void onDidReceiveBackgroundNotificationResponse(NotificationResponse notificationResponse){
    if (notificationResponse.payload != null) {
      print(notificationResponse.payload);
      if(notificationResponse.payload == "issue_payload"){
        if(navigatorKey.currentState != null){
          WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((timeStamp) {
            Navigator.of(navigatorKey.currentState!.context)
                .push(MaterialPageRoute(builder: (context) => MachineIssue(initialIndex: 2,)));
          });
        }
      }
    }
  }

Future<void> setupFlutterNotifications() async {
  if (isFlutterLocalNotificationsInitialized) {
    return;
  }
  channel = const AndroidNotificationChannel(
      'Nordic_Channel_7', // id
      'Nordic Notifications', // title
      description:
          'This channel is used for important notifications.', // description
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('alert'));

  customIssueChannel = const AndroidNotificationChannel(
      'Issue_Channel_1', // id
      'Issue Channel', // title
      description:
          'channel for issues notifications', // description
      importance: Importance.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('issue'));

  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  AndroidInitializationSettings androidInitializationSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  InitializationSettings initializationSettings = InitializationSettings(
    android: androidInitializationSettings,
  );


  flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
    onDidReceiveBackgroundNotificationResponse: onDidReceiveBackgroundNotificationResponse
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(customIssueChannel);

  
  isFlutterLocalNotificationsInitialized = true;
}

Future<void> showFlutterIssueNotification(String title, String body) async {
  if (!kIsWeb) {
    flutterLocalNotificationsPlugin.show(
      Random().nextInt(42949672),
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
            customIssueChannel.id, customIssueChannel.name,
            actions: <AndroidNotificationAction>[
              AndroidNotificationAction('id', 'ok',
                  titleColor: Colors.red, showsUserInterface: true),
            ],
            playSound: true,
            channelDescription: customIssueChannel.description,
            icon: '@drawable/ic_launcher',
            importance: Importance.max,
            priority: Priority.max),
      ),
      payload: "issue_payload"
    );
  }
}

Future<void> showFlutterNotification(String title, String body) async {
  if (!kIsWeb) {
    flutterLocalNotificationsPlugin.show(
      Random().nextInt(42949672),
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(channel.id, channel.name,
            playSound: true,
            channelDescription: channel.description,
            icon: '@drawable/ic_launcher_foreground',
            importance: Importance.high,
            priority: Priority.max),
      ),
    );
  }
}


Future<void> requestNotificationPermission() async {
  await Permission.notification.isDenied.then((value) async {
    if (value) {
      Permission.notification.request();
    }
  });
}

Future<String> getAndroidId() async {
  try {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String androidId = sharedPreferences.getString('androidId') ?? '';
    print(androidId);
    return androidId;
  } catch (error) {
    return "";
  }
}

Future<void> requestStoragePermission() async {
  if (await Permission.storage.isDenied) {
    await Permission.storage.request();
  }
}

Future<void> requestPhonePermission() async {
  if (await Permission.phone.isDenied) {
    await Permission.phone.request();
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print(message.data['title']);

  await setupFlutterNotifications();
  if (message.data['type'] == 'users') {
    print(message.data['title']);
    print(message.data['body']);
    await showFlutterNotification(message.data['title'], message.data['body']);
  } else if (message.data['type'] == 'device') {
    perror(message.data);
    String encoded = message.data['imeis'];
    List imeis = jsonDecode(encoded);
    if (imeis.contains(await getAndroidId())) {
      await showFlutterNotification(
          message.data['title'], message.data['body']);
    }
  } else if (message.data['type'] == 'zone') {
    String encoded = message.data['imeis'];
    String imei = await getAndroidId();
    List imeis = jsonDecode(encoded);
    if (imeis.contains(imei)) {
      await showFlutterNotification(
          message.data['title'], message.data['body']);
    }
  } else if (message.data['type'] == 'issue') {
    print("data is ${message.data}");
    await showFlutterIssueNotification(message.data['title'],message.data['body']);
  } else if (message.data['type'] == 'issue_closed') {
    await showFlutterIssueNotification(
        message.data['title'], message.data['body']);
  } else if (message.data['type'] == 'issue_not_closed_notify') {
    final player = AudioPlayer();
    await player.play(AssetSource('audios/issue.mp3'), volume: 2, balance: 2);
  } else {
    print('not');
  }
}


GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheRepositoryImpl.init();
  await Firebase.initializeApp();

  await setupFlutterNotifications();


  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    perror(message.data);
    if (message.data['type'] == 'users') {
      await showFlutterNotification(
          message.data['title'], message.data['body']);
    } else if (message.data['type'] == 'device') {
      String encoded = message.data['imeis'];
      List imeis = jsonDecode(encoded);
      if (imeis.contains(await getAndroidId())) {
        await showFlutterNotification(
            message.data['title'], message.data['body']);
      }
    } else if (message.data['type'] == 'zone') {
      String encoded = message.data['imeis'];
      String imei = await getAndroidId();
      List imeis = jsonDecode(encoded);
      if (imeis.contains(imei)) {
        await showFlutterNotification(
            message.data['title'], message.data['body']);
      }
    } else if (message.data['type'] == 'issue') {
      print(message.data);
      await showFlutterIssueNotification(
          message.data['title'], message.data['body']);
    } else if (message.data['type'] == 'issue_closed') {
      await showFlutterIssueNotification(
          message.data['title'], message.data['body']);
    } else if (message.data['type'] == 'issue_not_closed_notify') {
      final player = AudioPlayer();
      await player.play(AssetSource('audios/issue.mp3'), volume: 2, balance: 2,mode: PlayerMode.lowLatency);
    } else {
      print('not');
    }
  });

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  FirebaseMessaging.instance.subscribeToTopic('dev');



  // await initializeService();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: Colors.transparent)
  );
  await CacheRepositoryImpl.init();


  // runApp(
  //   notificationOpenedApp ? MaterialApp(
  //     navigatorKey: navigatorKey,
  //     title: 'Sjekk',
  //     debugShowCheckedModeBanner: false,
  //     theme: ThemeData(
  //         primaryColor: ThemeHelper.secondaryColor,
  //         textButtonTheme: TextButtonThemeData(
  //             style: ButtonStyle(
  //                 foregroundColor:
  //                 MaterialStatePropertyAll<Color>(Colors.white)))),
  //     home: MachineIssue(initialIndex: 2,),
  //   ) :AppEntryPoint(token: token,role: role,)
  // );
  runApp(
    MultiBlocProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider.instance..initialize()),
        ChangeNotifierProvider(create: (context) => IssueProvider()),
        ChangeNotifierProvider(create: (context) => ComplaintsProvider()),
      ], 
      child: AppEntryPoint()
    )
  );
  await requestStoragePermission();
  await requestPhonePermission();
  await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
}

class AppEntryPoint extends StatefulWidget {

  @override
  State<AppEntryPoint> createState() => _AppEntryPointState();
}

class _AppEntryPointState extends State<AppEntryPoint> {
  final platform = const MethodChannel('unique_id');

  Future<void> saveAndroidId() async {
    try {
      final String androidId = await platform.invokeMethod('getAndroidId');
      print(androidId);
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      await sharedPreferences.setString('androidId', androidId);
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    saveAndroidId();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Sjekk',
      debugShowCheckedModeBanner: false,
      theme: ThemeHelper.theme,
      home: SplashScreen(),
    );
  }
}
