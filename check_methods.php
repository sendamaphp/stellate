<?php
require 'vendor/autoload.php';
$game = new ReflectionClass('Sendama\Engine\Game');
foreach($game->getMethods() as $method) {
    echo $method->getName() . PHP_EOL;
}
