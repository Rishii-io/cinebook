<?php
/**
 * CineBook OTP Email Sender using PHPMailer
 * 
 * SETUP INSTRUCTIONS:
 * 1. Place this file in: C:\xampp\htdocs\MovieBookingSystem\php\send_otp.php
 * 2. Install PHPMailer via Composer in that directory:
 *       cd C:\xampp\htdocs\MovieBookingSystem\php
 *       composer require phpmailer/phpmailer
 *    OR manually download PHPMailer and place in php/PHPMailer/src/
 * 3. Enable XAMPP Apache and make sure it's running on port 80
 * 4. Set your Gmail App Password below (Google Account > Security > 2-Step Verification > App Passwords)
 * 5. The Java OTPUtil calls: http://localhost/MovieBookingSystem/php/send_otp.php
 */

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');

// ======= CONFIGURE YOUR EMAIL HERE =======
define('SMTP_HOST', 'smtp.gmail.com');
define('SMTP_PORT', 587);
define('SMTP_USER', 'your-gmail@gmail.com');   // <-- Change this
define('SMTP_PASS', 'your-app-password-here'); // <-- Change this (16-char App Password)
define('FROM_EMAIL', 'noreply@cinebook.com');
define('FROM_NAME', 'CineBook');
// ==========================================

$email   = isset($_POST['email'])   ? trim($_POST['email'])   : '';
$otp     = isset($_POST['otp'])     ? trim($_POST['otp'])     : '';
$purpose = isset($_POST['purpose']) ? trim($_POST['purpose']) : 'VERIFICATION';

if (empty($email) || empty($otp)) {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Email and OTP are required']);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Invalid email address']);
    exit;
}

$titles = [
    'REGISTRATION'    => 'Email Verification',
    'PASSWORD_RESET'  => 'Password Reset',
    'CHANGE_PASSWORD' => 'Password Change Verification',
    'ACCOUNT_DELETE'  => 'Account Deletion Confirmation',
    'LOGIN_2FA'       => 'Two-Factor Authentication',
];
$purposeTitle = $titles[$purpose] ?? 'Verification';
$subject = 'CineBook - ' . $purposeTitle . ' OTP';

$body = "
<div style='font-family:Inter,Arial,sans-serif;max-width:520px;margin:0 auto;background:#0f0f1a;color:#f0f0f5;border-radius:16px;overflow:hidden;border:1px solid rgba(124,58,237,0.2);'>
    <div style='background:linear-gradient(135deg,#7c3aed,#a855f7);padding:32px;text-align:center;'>
        <div style='font-size:32px;margin-bottom:8px;'>🎬</div>
        <h1 style='margin:0;font-size:24px;font-weight:800;color:#fff;'>CineBook</h1>
        <p style='margin:8px 0 0;opacity:0.9;font-size:14px;color:#f0d0ff;'>{$purposeTitle}</p>
    </div>
    <div style='padding:36px;text-align:center;'>
        <p style='color:#a0a0b5;margin-bottom:24px;font-size:15px;'>Your One-Time Password (OTP) is:</p>
        <div style='background:rgba(124,58,237,0.15);border:2px solid rgba(124,58,237,0.4);border-radius:14px;padding:24px;margin:0 auto 24px;display:inline-block;min-width:200px;'>
            <span style='font-size:40px;font-weight:900;letter-spacing:10px;color:#a855f7;'>{$otp}</span>
        </div>
        <p style='color:#6b6b80;font-size:13px;margin-bottom:8px;'>⏱ This OTP expires in <strong style=\"color:#f0f0f5;\">5 minutes</strong>.</p>
        <p style='color:#6b6b80;font-size:12px;'>If you didn't request this, please ignore this email.</p>
    </div>
    <div style='background:rgba(255,255,255,0.03);padding:16px;text-align:center;font-size:11px;color:#6b6b80;border-top:1px solid rgba(255,255,255,0.06);'>
        &copy; 2026 CineBook. All rights reserved.
    </div>
</div>";

// Try PHPMailer (Composer autoload or manual)
$phpmailerLoaded = false;

// Try Composer autoload first
if (file_exists(__DIR__ . '/vendor/autoload.php')) {
    require __DIR__ . '/vendor/autoload.php';
    $phpmailerLoaded = class_exists('PHPMailer\PHPMailer\PHPMailer');
}

// Try manual install
if (!$phpmailerLoaded && file_exists(__DIR__ . '/PHPMailer/src/PHPMailer.php')) {
    require __DIR__ . '/PHPMailer/src/Exception.php';
    require __DIR__ . '/PHPMailer/src/PHPMailer.php';
    require __DIR__ . '/PHPMailer/src/SMTP.php';
    $phpmailerLoaded = true;
}

try {
    if ($phpmailerLoaded) {
        $mail = new PHPMailer\PHPMailer\PHPMailer(true);
        $mail->isSMTP();
        $mail->Host       = SMTP_HOST;
        $mail->SMTPAuth   = true;
        $mail->Username   = SMTP_USER;
        $mail->Password   = SMTP_PASS;
        $mail->SMTPSecure = PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port       = SMTP_PORT;
        $mail->CharSet    = 'UTF-8';
        $mail->setFrom(SMTP_USER, FROM_NAME);
        $mail->addAddress($email);
        $mail->isHTML(true);
        $mail->Subject = $subject;
        $mail->Body    = $body;
        $mail->AltBody = "Your CineBook OTP for {$purposeTitle}: {$otp}. Expires in 5 minutes.";
        $mail->send();
        echo json_encode(['success' => true, 'message' => 'OTP sent via PHPMailer', 'method' => 'phpmailer']);
    } else {
        // Fallback: PHP mail()
        $headers  = "MIME-Version: 1.0\r\n";
        $headers .= "Content-type: text/html; charset=UTF-8\r\n";
        $headers .= "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
        $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
        $sent = @mail($email, $subject, $body, $headers);
        if ($sent) {
            echo json_encode(['success' => true, 'message' => 'OTP sent via mail()', 'method' => 'mail']);
        } else {
            // PHPMailer not installed — OTP is in DB, development fallback
            error_log("CineBook: PHPMailer not available and mail() failed for $email. OTP=$otp");
            echo json_encode(['success' => true, 'message' => 'OTP stored in DB (mail not configured)', 'method' => 'dev_fallback']);
        }
    }
} catch (Exception $e) {
    error_log("CineBook OTP send error: " . $e->getMessage());
    echo json_encode(['success' => false, 'message' => 'Mail error: ' . $e->getMessage()]);
}
?>
