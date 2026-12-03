<?php
require_once 'function.php';


$featuredCourses = [
    [
        "title" => "Web Development",
        "description" => "Learn how to build web pages using HTML and CSS.",
        "image" => "gall.jpg",
        "alt" => "Course picture for the Web Development module",
        "topics" => ["HTML basics", "CSS layouts", "Responsive design"],
        "category" => ["Level" => "Beginner", "Length" => 6]
    ],
    [
        "title" => "Databases",
        "description" => "Understand how data is stored and searched.",
        "image" => "gall.jpg",
        "alt" => "Course picture for the Databases module",
        "topics" => ["Tables and keys", "SQL queries", "Normalization"],
        "category" => ["Level" => "Intermediate", "Length" => 5]
    ],
    [
        "title" => "Networking",
        "description" => "See how computers talk to each other.",
        "image" => "gall.jpg",
        "alt" => "Course picture for the Networking module",
        "topics" => ["IP addresses", "Protocols", "Network devices"],
        "category" => ["Level" => "Beginner", "Length" => 4]
    ]
];


$beginnerCourses = getCoursesByLevel($featuredCourses, "Beginner");
$courseSummaries = getCourseSummaries($featuredCourses);
$totalWeeks = getTotalWeeks($featuredCourses);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Padhai - Student Learning Resource Platform</title>
  <link rel="stylesheet" href="learning.css">
</head>
<body>

  <header>
    <div class="header-inner">
      <h1 class="logo">PAD<span>HAI</span></h1>
      <p class="tagline">Free study resources for every student</p>
    </div>

    <input type="checkbox" id="menu-toggle">
    <label for="menu-toggle" class="menu-button">Menu</label>

    <nav>
      <ul>
        <li><a href="#home">Home</a></li>
        <li><a href="#modules">Modules</a></li>
        <li><a href="#media">Media</a></li>
        <li><a href="#announcements">Announcements</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
    </nav>
  </header>

  <main>
    <section id="home" class="hero">
      <figure>
        <img src="grp.png" alt="A group of students studying together">
      </figure>
      <div class="hero-text">
        <h2>Welcome to Padhai</h2>
        <p>Padhai is a place where students can find course notes, videos and audio lessons in one page. Pick a module below and start studying.</p>
        <a href="#modules" class="button">Browse modules</a>
      </div>
    </section>

    <div class="page-layout">

      <div class="content">

        <section id="modules">
          <h2>Learning Modules</h2>
          <p>These are the main modules for this semester.</p>

          <div class="card-grid">
            <?php
            foreach ($featuredCourses as $course) {
                echo "<article class=\"card\">";
                echo "<img src=\"" . $course["image"] . "\" alt=\"" . $course["alt"] . "\">";
                echo "<h3>" . $course["title"] . "</h3>";
                echo "<p>" . $course["description"] . "</p>";
                echo "<ul>";
                foreach ($course["topics"] as $topic) {
                    echo "<li>" . $topic . "</li>";
                }
                echo "</ul>";
                echo "<a href=\"#\">View notes</a>";
                echo "</article>";
            }
            ?>

            <article class="card wide">
              <img src="gall.jpg" alt="Course picture for the Digital Library">
              <h3>Digital Library</h3>
              <p>Browse e-books, past papers and reference material for all modules. Everything is free to read and download for enrolled students.</p>
              <a href="#">Open library</a>
            </article>
          </div>
        </section>

        <section id="beginner">
          <h2>Beginner Courses</h2>
          <p>New to the subject? Start with these modules.</p>

          <div class="card-grid">
            <?php
            foreach ($beginnerCourses as $course) {
                echo "<article class=\"card\">";
                echo "<img src=\"" . $course["image"] . "\" alt=\"" . $course["alt"] . "\">";
                echo "<h3>" . $course["title"] . "</h3>";
                echo "<p>" . $course["description"] . "</p>";
                echo "<ul>";
                foreach ($course["topics"] as $topic) {
                    echo "<li>" . $topic . "</li>";
                }
                echo "</ul>";
                echo "<a href=\"#\">View notes</a>";
                echo "</article>";
            }
            ?>
          </div>
        </section>

        <section id="glance">
          <h2>Course at a glance</h2>
          <ul>
            <?php
            foreach ($courseSummaries as $summary) {
                echo "<li>" . $summary . "</li>";
            }
            ?>
          </ul>
          <?php
          echo "<p>Total study time: " . formatDuration($totalWeeks) . "</p>";
          ?>
        </section>

        <section id="media">
          <h2>Video and Audio Lessons</h2>
          <p>Watch a lesson or listen to some music while you study. Use the controls to play, pause and change the volume.</p>

          <figure class="media-box">
            <video controls width="640">
              <source src="lesson.mp4" type="video/mp4">
              Your browser does not support the video tag.
            </video>
            <figcaption>Video: Introduction to HTML and CSS, with background music.</figcaption>
          </figure>

          <figure class="media-box">
            <audio controls>
              <source src="study-music.mp3" type="audio/mpeg">
              Your browser does not support the audio tag.
            </audio>
            <figcaption>Audio: Calm background music for studying.</figcaption>
          </figure>
        </section>

        <section id="announcements">
          <h2>Announcements</h2>
          <article class="notice">
            <h3>Database Lab 04 deadline</h3>
            <p>Submit your lab on the student portal by 11:59 PM on 18 March.</p>
          </article>
          <article class="notice">
            <h3>Library opening hours</h3>
            <p>The library is now open until 9 PM on weekdays during exam season.</p>
          </article>
          <article class="notice">
            <h3>New video lesson added</h3>
            <p>A new introduction to HTML and CSS video is now available in the media section.</p>
          </article>
        </section>

      </div>

      <aside>
        <div class="side-box">
          <h3>Quick Links</h3>
          <ul>
            <li><a href="#">Course syllabi</a></li>
            <li><a href="#">Academic calendar</a></li>
            <li><a href="#">Digital library</a></li>
            <li><a href="#">Learning support</a></li>
          </ul>
        </div>

        <div class="side-box">
          <h3>Upcoming Deadlines</h3>
          <ul>
            <li><strong>18 Mar</strong> - Database Lab 04</li>
            <li><strong>25 Mar</strong> - Web Project</li>
            <li><strong>02 Apr</strong> - Networking Quiz</li>
          </ul>
        </div>

        <div class="side-box">
          <h3>Study Tip</h3>
          <p>Study in short blocks of 25 minutes and take a 5 minute break between them.</p>
        </div>
      </aside>

    </div>
  </main>

  <footer id="contact">
    <div class="footer-grid">
      <div>
        <h3>Padhai</h3>
        <p>A simple platform made for students to find study resources.</p>
      </div>
      <div>
        <h3>Pages</h3>
        <ul>
          <li><a href="#modules">Modules</a></li>
          <li><a href="#media">Media</a></li>
          <li><a href="#announcements">Announcements</a></li>
        </ul>
      </div>
      <div>
        <h3>Contact</h3>
        <p>Email: support@phadai.example</p>
        <p>Phone: 01-0000000</p>
      </div>
    </div>
    <p class="copyright">&copy; 2026 Padhai. Made for the 5CS045 workshop.</p>
  </footer>

</body>
</html>