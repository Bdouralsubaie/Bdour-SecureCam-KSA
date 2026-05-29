<?php

// استدعاء ملف الاتصال بقاعدة البيانات
require_once "db_connect.php";

// استقبال القيم القادمة من التطبيق
$email = $_POST['email'] ?? '';
$password = $_POST['password'] ?? '';

if (empty($email) || empty($password)) {
    echo json_encode(["status" => "error", "message" => "يرجى إدخال البريد وكلمة المرور"]);
    exit();
}

// 🧠 التحقق من وجود المستخدم في الجدول
$sql = "SELECT * FROM user WHERE email = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $email);
$stmt->execute();
$result = $stmt->get_result();

// ✅ إذا وجد المستخدم
if ($result->num_rows > 0) {
    $row = $result->fetch_assoc();

    // التحقق من كلمة المرور (إذا غير مشفرة)
    if ($row['password'] === $password) {
        echo json_encode([
            "status" => "success",
            "message" => "تم تسجيل الدخول بنجاح",
            "user" => [
                "user_id" => $row["user_id"],
                "name" => $row["name"],
                "email" => $row["email"]
            ]
        ]);
    } else {
        echo json_encode([
            "status" => "invalid",
            "message" => "كلمة المرور غير صحيحة"
        ]);
    }
} else {
    echo json_encode([
        "status" => "invalid",
        "message" => "البريد الإلكتروني غير مسجل"
    ]);
}

$stmt->close();
$conn->close();
?>
