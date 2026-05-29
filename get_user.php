<?php
require_once 'db_connect.php';

// التحقق من أن الإيميل موجود في الطلب
if (isset($_POST['email'])) {
    $email = $_POST['email'];

    $sql = "SELECT name, email, password FROM user WHERE email = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        $row = $result->fetch_assoc();
        echo json_encode([
            "status" => "success",
            "user" => $row
        ]);
    } else {
        echo json_encode(["status" => "error", "message" => "المستخدم غير موجود"]);
    }

    $stmt->close();
    $conn->close();
} else {
    echo json_encode(["status" => "error", "message" => "لم يتم إرسال البريد الإلكتروني"]);
}
?>
