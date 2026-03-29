<?php
declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

$id = filter_input (INPUT_GET, 'id', FILTER_VALIDATE_INT);
if (!$id) {
    include 'page-not-found.php';
}

$sql = "SELECT id, name, description FROM genre WHERE id=:id;";
$genre = pdo($pdo, $sql, [$id])->fetch();
if (!$genre) {
    include 'page-not-found.php';
}

$sql = "SELECT g.id, g.title, g.tagline, g.genre_id, g.developer_id,
                gen.name AS genre,
                dev.name AS developer,
                m.file_name AS image_file,
                m.alt_text AS image_alt
            FROM game       AS g
            JOIN genre      AS gen ON g.genre_id = gen.id
            JOIN developer  AS dev ON g.developer_id = dev.id
            LEFT JOIN media AS m   ON g.media_id = m.id
            WHERE g.genre_id = :id AND g.is_published = 1
            ORDER BY g.id DESC;";
$games = pdo($pdo, $sql, [$id])->fetchAll();

$sql = "SELECT id, name FROM genre WHERE is_active = 1;";
$navigation  = pdo($pdo, $sql)->fetchAll();
$section     = $genre['id'];
$title       = $genre['name'];
$description = $genre['description'];
?>
<?php include 'includes/header.php'; ?>
    <main class="container" id ="content">
        <section class="header">
            <h1><?= html_escape($genre['name']) ?> Games</h1>
            <p><?= html_escape($genre['description']) ?></p>
        </section>
        <section class="grid">
        <?php foreach ($games as $game) { ?>
            <article class="tagline">
                <a href="game.php?id=<?= $game['id'] ?>">
                    <img src="uploads/<?= html_escape($game['image_file'] ?? 'blank.png') ?>"
                        alt="<?= html_escape($game['image_alt']) ?>">
                    <h2><?= html_escape($game['title']) ?></h2>
                    <p><?= html_escape($game['tagline']) ?></p>
                </a>
                <p class="credit">
                    Genre: <a href="genre.php?id=<?=$game['genre_id'] ?>">
                    <?= html_escape($game['genre']) ?></a>
                    by <a href="developer.php?id=<?=$game['developer_id'] ?>">
                    <?= html_escape($game['developer']) ?></a>
                </p>
            </article>
        <?php } ?>
        </section>
    </main>
<?php include 'includes/footer.php'; ?>