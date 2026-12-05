<?php 

// --- إعدادات قاعدة البيانات ---
$conn = new mysqli(getenv('DB_HOST'), getenv('DB_USER'), getenv('DB_PASS'), getenv('DB_NAME'));

if ($conn->connect_error) {
    error_log("Database connection failed: " . $conn->connect_error);
    echo("Database connection failed.");
}

// --- إعدادات الموقع ---
$websiteTitle = "AniPaca"; // غير الاسم زي ما تحب
$protocol = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? "https" : "http";
$websiteUrl = "{$protocol}://{$_SERVER['SERVER_NAME']}";
$websiteLogo = $websiteUrl . "/public/logo/logo.png";
$contactEmail = "raisulentertainment@gmail.com";

$version = "1.0.3";

$discord = "https://dcd.gg/anipaca";
$github = "https://github.com/PacaHat";
$telegram = "https://t.me/anipaca";
$instagram = "https://www.instagram.com/pxr15_"; 

// --- إعدادات الـ API (هنا السر عشان الصور تظهر) ---
// الرابط ده هو اللي بيجيب الأنمي والصور. جربته وجاب نتيجة كويسة.
$zpi = "https://api-consumet-org-three.vercel.app/";

// Built-in PHP proxy
$proxy = $websiteUrl . "/src/ajax/proxy.php?url=";

$banner = $websiteUrl . "/public/images/banner.png";

// --- إعدادات الألوان (عشان نخلي الموقع أسود) ---
// للأسف الكود ده مش بيقرأ الألوان مباشرة، بس حبيت أضيفها لو في ملف تاني بيستخدمها.
$theme_color = "#000000"; 
$bg_color = "#000000";
$text_color = "#ffffff";
