<?php
declare(strict_types = 1);
require 'includes/database-connection.php';
require 'includes/functions.php';

$term  = filter_input(INPUT_GET, 'term');
$show  = filter_input(INPUT_GET, 'show', FILTER_VALIDATE_INT) ?? 3;
$from  = filter_input(INPUT_GET, 'from', FILTER_VALIDATE_INT) ?? 0;
$count = 0;
$games = [];

if ($term) {
    $arguments['term1'] = '%' . $term .'%';
    $arguments['term2'] = '%' . $term .'%';
    $arguments['term3'] = '%' . $term .'%';

    $sql = "SELECT COUNT(title) FROM game
             WHERE (title LIKE :term1 OR tagline LIKE :term2 OR description LIKE :term3)
               AND is_published = 1;";
    $count = pdo($pdo, $sql, $arguments)->fetchColumn();

    if ($count > 0) {
        $arguments['show'] = $show;
        $arguments['from'] = $from;
        $sql = "SELECT g.id, g.title, g.tagline, g.genre_id, g.developer_id,
                       gen.name AS genre,
                       dev.name AS developer,
                       m.file_name AS image_file,
                       m.alt_text AS image_alt
                FROM game       AS g
                JOIN genre      AS gen ON g.genre_id = gen.id
                JOIN developer  AS dev ON g.developer_id = dev.id
                LEFT JOIN media AS m   ON g.media_id = m.id
                WHERE (g.title LIKE :term1 OR g.tagline LIKE :term2 OR g.description LIKE :term3)
                  AND g.is_published = 1
                ORDER BY g.id DESC
                LIMIT :show OFFSET :from;";
        $games = pdo($pdo, $sql, $arguments)->fetchAll();
    }
}

$sql = "SELECT id, name FROM genre WHERE is_active = 1;";
$navigation  = pdo($pdo, $sql)->fetchAll();

$section     = '';
$title       = "Search Games";
$description = "Search for games by title or description";
$total_pages = ceil($count / $show);
?>
<?php include 'includes/header.php'; ?>
    <section class="container" id="content">
      <form action="search.php" method="get" class="form-search">
        <label for="search"><span>Search for: </span></label>
        <input type="text" name="term" value="<?= html_escape($term) ?>" id="search" 
        /><input type="submit" value="Search" class="btn btn-search" />
      </form>
      <?php if ($term) { ?><p><b>Games found:</b> <?= $count ?></p><?php } ?>
    </section>

    <main class="container grid">
      <?php foreach ($games as $game) { ?>
      <article class="tagline">
        <a href="game.php?id=<?= $game['id'] ?>">
          <img src="uploads/<?= html_escape($game['image_file'] ?? 'blank.png') ?>"
               alt="<?= html_escape($game['image_alt']) ?>">
          <h2><?= html_escape($game['title']) ?></h2>
          <p><?= html_escape($game['tagline']) ?></p>
        </a>
        <p class="credit">
          Genre: <a href="genre.php?id=<?= $game['genre_id'] ?>"><?= html_escape($game['genre']) ?></a>
          by <a href="developer.php?id=<?= $game['developer_id'] ?>"><?= html_escape($game['developer']) ?></a>
        </p>
      </article>
      <?php } ?>
    </main>

    <?php if ($count > $show) { ?>
    <nav class="pagination container">
      <ul>
      <?php for ($i = 1; $i <= $total_pages; $i++) { ?>
        <li>
          <a href="?term=<?= html_escape($term) ?>&show=<?= $show ?>&from=<?= (($i - 1) * $show) ?>"
            class="btn <?= ($from == ($i - 1) * $show) ? 'active' : '' ?>">
            <?= $i ?>
          </a>
        </li>
      <?php } ?>
      </ul>
    </nav>
    <?php } ?>
<?php include 'includes/footer.php'; ?>