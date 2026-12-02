<?php
$path = file_exists('input.txt') ? 'input.txt' : 'example.txt';
$lines = file($path, FILE_IGNORE_NEW_LINES);
echo "PHP: read " . count($lines) . " lines from $path\n";
echo "Part 1: TODO\n";
echo "Part 2: TODO\n";
