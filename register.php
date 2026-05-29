
<?php
// استيراد الاتصال بقاعدة البيانات
require_once 'db_connect.php';

// استقبال البيانات من التطبيق
$name = $_POST['name'];
$email = $_POST['email'];
$password = $_POST['password']; // حفظ كلمة المرور بدون تشفير

// التأكد مما إذا كان البريد الإلكتروني قد تم إرساله
$email = isset($_POST['email']) && !empty($_POST['email']) ? $_POST['email'] : 'لا يوجد';


// التحقق من عدم وجود المستخدم مسبقًا
$check_sql = "SELECT * FROM user WHERE email = ?";
$stmt = $conn->prepare($check_sql);
$stmt->bind_param("s", $email);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    echo json_encode(["status" => "error", "message" => "الايميل مستخدم بالفعل"]);
} else {
    // إدخال البيانات في الجدول
    $insert_sql = "INSERT INTO user (name, email, password) VALUES (?, ?, ?)";
    $stmt = $conn->prepare($insert_sql);
    $stmt->bind_param("sss", $name, $email, $password);

    if ($stmt->execute()) {
        echo json_encode(["status" => "success", "message" => "تم التسجيل بنجاح"]);
    } else {
        echo json_encode(["status" => "error", "message" => "خطأ في التسجيل"]);
    }
}

// إغلاق الاتصال
$stmt->close();
$conn->close();
?>
