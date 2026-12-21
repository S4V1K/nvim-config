<?php

$t = date('H');
echo '<p>The hour (of the server) is '.$t;
echo ', and will give the following message:</p>';
$bad = 1;

if ($t < '10') {
    echo 'have a good morning';
} elseif ($t < '20') {
    echo 'Have a good day!';
} else {
    echo 'Have a good night!';
}
