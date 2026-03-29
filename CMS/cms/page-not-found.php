<?php
declare(strict_types = 1);                                    // Use strict types
http_response_code(404);                                      // Set HTTP response code
require_once 'includes/database-connection.php';              // Create PDO object
require_once 'includes/functions.php';                        // Include functions

// SQL to get genres for the navigation bar
$sql = "SELECT id, name FROM genre WHERE is_active = 1;"; 
$navigation  = pdo($pdo, $sql)->fetchAll();                   // Get navigation genres
$section     = '';                                            // Current section
$title       = 'Game Not Found';                              // HTML <title> content
$description = 'The game or page you are looking for does not exist.'; // Meta description
?>
<?php require_once 'includes/header.php'; ?>
  <main class="container" id="content">
    <h1>Sorry! We cannot find that page.</h1>
    <p>The game or information you are looking for might have been removed or moved to a different genre.</p>
    <p>Try returning to the <a href="index.php">Storefront</a> or email our support team at 
      <a href="mailto:support@steam-library.test">support@steam-library.test</a></p>
  </main>
<?php
require_once 'includes/footer.php';
exit;
?>