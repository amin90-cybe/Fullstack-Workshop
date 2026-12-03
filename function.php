<?php
function formatDuration($weeks) {
    if ($weeks == 1) {
        return "1 week";
    } else {
        return $weeks . " weeks";
    }
}
function getCoursesByLevel($courses, $level) {
    return array_filter(
        $courses,
        fn($course) => $course["category"]["Level"] === $level
    );
}
function getCourseSummaries($courses) {
    return array_map(
        fn($course) => $course["title"] . " (" . formatDuration($course["category"]["Length"]) . ")",
        $courses
    );
}
function getTotalWeeks($courses) {
    return array_reduce(
        $courses,
        fn($sum, $course) => $sum + $course["category"]["Length"],
        0
    );
}
?>