<?php
function greeting(): string { return "Hello World!"; }

if (greeting() !== "Hello World!") {
    fwrite(STDERR, "FAIL: unexpected greeting: " . greeting() . "\n");
    exit(1);
}
echo "ok\n";
