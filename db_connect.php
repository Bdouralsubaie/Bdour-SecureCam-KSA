<?php
$servername = "localhost";
$username = "root";  // المستخدم الافتراضي لـ XAMPP
$password = "";       // بدون كلمة مرور افتراضيًا
$dbname = "secure_db"; // اسم قاعدة البيانات

// إنشاء الاتصال بقاعدة البيانات
$conn = new mysqli($servername, $username, $password, $dbname);

// التحقق من نجاح الاتصال
if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "فشل الاتصال بقاعدة البيانات: " . $conn->connect_error]));
}

// دعم اللغة العربية في قاعدة البيانات
$conn->set_charset("utf8");
?>
