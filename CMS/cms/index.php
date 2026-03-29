<?php
declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

// Fetch the 6 latest published games
$sql = "SELECT g.id, g.title, g.tagline, g.genre_id, g.developer_id, g.price,
                gen.name AS genre,
                dev.name AS developer,
                m.file_name AS image_file,
                m.alt_text AS image_alt
            FROM game       AS g
            JOIN genre      AS gen ON g.genre_id = gen.id
            JOIN developer  AS dev ON g.developer_id = dev.id
            LEFT JOIN media AS m   ON g.media_id = m.id
            WHERE g.is_published = 1
            ORDER BY g.id DESC
            LIMIT 6;";
$games = pdo($pdo, $sql)->fetchAll();
        
// Navigation now uses the genre table
$sql = "SELECT id, name FROM genre WHERE is_active = 1;";
$navigation  = pdo($pdo, $sql)->fetchAll();

$section     = '';
$title       = "Games Lib";
$description = "Browse the latest games in our library";
?>
<?php include 'includes/header.php'; ?>
    <main class="container grid" id ="content">
        <?php foreach ($games as $game) { ?>
            <article class="tagline">
                <a href="game.php?id=<?= $game['id'] ?>">
                    <img src="uploads/<?= html_escape($game['image_file'] ?? 'blank.png') ?>"
                        alt="<?= html_escape($game['image_alt']) ?>">
                    <h2><?= html_escape($game['title']) ?></h2>
                    <p><?= html_escape($game['tagline']) ?></p>
                    <p class="price">$<?= html_escape((string)$game['price']) ?></p>
                </a>
                <p class="credit">
                    Genre: <a href="genre.php?id=<?=$game['genre_id'] ?>">
                    <?= html_escape($game['genre']) ?></a>
                    by <a href="developer.php?id=<?=$game['developer_id'] ?>">
                    <?= html_escape($game['developer']) ?></a>
                </p>
            </article>
        <?php } ?>
    </main>
<?php include 'includes/footer.php'; ?>