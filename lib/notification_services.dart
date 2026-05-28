import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Khởi tạo dịch vụ thông báo
  Future<void> initNotification() async {
    // Khởi tạo múi giờ cho hệ thống
    tz.initializeTimeZones();

    // Cấu hình cho Android
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Cấu hình chung
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    // Xin quyền và khởi tạo trên Android (Yêu cầu từ Android 13+)
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    await _notificationsPlugin.initialize(initializationSettings);
  }

  // Hành động 1: Hiển thị notification ngay lập tức khi nhấn "Lưu"
  Future<void> showInstantNotification(String title) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'todo_instant_channel',
      'Instant Notifications',
      channelDescription: 'Thông báo khi thêm công việc mới',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _notificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000, // ID ngẫu nhiên không trùng
      'Đã thêm lịch thành công! 📝',
      'Công việc: $title',
      notificationDetails,
    );
  }

  // Hành động 2: Thiết lập lịch nhắc nhở theo thời gian đã chọn
  Future<void> scheduleNotification(int id, String title, DateTime scheduledTime) async {
    // Kiểm tra nếu thời gian chọn nằm trong quá khứ thì không lên lịch
    if (scheduledTime.isBefore(DateTime.now())) return;

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'todo_schedule_channel',
      'Scheduled Notifications',
      channelDescription: 'Thông báo nhắc nhở công việc theo lịch',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    // Chuyển đổi DateTime sang dạng TZDateTime của thư viện timezone
    final tz.TZDateTime tzScheduledTime = tz.TZDateTime.from(scheduledTime, tz.local);

    await _notificationsPlugin.zonedSchedule(
      id,
      'Nhắc nhở công việc! ⏰',
      title,
      tzScheduledTime,
      notificationDetails,
      // androidAllowWhileIdle: true,
      // uiLocalNotificationDateInterpretation:
      //     UILocalNotificationDateInterpretation.absoluteTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}