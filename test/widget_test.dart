import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes/main.dart'; // تأكد أن هذا المسار يشير لملف main الصحيح
import 'package:notes/Screen/LoginScreen.dart';

void main() {
  testWidgets('تحقق من ظهور صفحة تسجيل الدخول عند تشغيل التطبيق', (WidgetTester tester) async {
    // 1. بناء التطبيق وضخ الإطار الأول
    // ملاحظة: قد تحتاج لتعديل MyNotesApp إذا غيرت الاسم في الـ main
    await tester.pumpWidget(const MyNotesApp());

    // 2. التحقق من وجود صفحة LoginScreen في شجرة الوجدات
    expect(find.byType(LoginScreen), findsOneWidget);

    // 3. يمكنك البحث عن نصوص معينة موجودة داخل صفحة الـ Login
    // مثلاً إذا كان هناك زر مكتوب عليه "Login" أو "تسجيل الدخول"
    // expect(find.text('Login'), findsOneWidget);
  });
}