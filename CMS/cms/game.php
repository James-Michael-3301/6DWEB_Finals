<?php
declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

$id = filter_input (INPUT_GET, 'id', FILTER_VALIDATE_INT);
if (!$id) {
    include 'page-not-found.php';
}

$sql = "SELECT g.title, g.tagline, g.description, g.release_date, g.genre_id, g.developer_id, g.price,
                gen.name AS genre,
                dev.name AS developer,
                m.file_name AS image_file,
                m.alt_text AS image_alt
            FROM game       AS g
            JOIN genre      AS gen ON g.genre_id = gen.id
            JOIN developer  AS dev ON g.developer_id = dev.id
            LEFT JOIN media AS m   ON g.media_id = m.id
            WHERE g.id = :id AND g.is_published = 1;";

$game = pdo($pdo, $sql, [$id])->fetch();
if (!$game) {
    include 'page-not-found.php';
}

$sql = "SELECT id, name FROM genre WHERE is_active = 1;";
$navigation  = pdo($pdo, $sql)->fetchAll();
$section     = $game['genre_id'];
$title       = $game['title'];
$description = $game['tagline'];
?>
<?php include 'includes/header.php'; ?>
    <main class="article container" id="content">
        <section class="image">
            <img src="uploads/<?= html_escape($game['image_file'] ?? 'blank.png') ?>"
                alt="<?= html_escape($game['image_alt']) ?>">
        </section>
        <section class="text">
            <h1><?= html_escape($game['title']) ?></h1>
            
            <div class="game-stats-box">
                <div class="price">Price: $<?= html_escape((string)$game['price']) ?></div>
                <div class="date">Released: <?= format_date($game['release_date']) ?></div>
                <p class="credit">
                    Genre: <a href="genre.php?id=<?= $game['genre_id'] ?>"><?= html_escape($game['genre']) ?></a> 
                    by <a href="developer.php?id=<?= $game['developer_id'] ?>">
                    <?= html_escape($game['developer']) ?></a>
                </p>
            </div>

            <div class="content"><?= html_escape($game['description']) ?></div>
        </section>
    </main>
<?php include 'includes/footer.php'; ?>