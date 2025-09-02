<?php

    include_once('_config.php');
    // $root = $_SERVER['DOCUMENT_ROOT'];
    // echo $root.'/model/';exit;
$url = '';
// if(isset($_GET['url']))
// {
    // $host = __DIR__;
    // echo $host;exit;
    $request = $_GET['url'];
    MyAutoload::start();
    $routeur = new Routeur($request);
    $routeur->renderController();
// }else{ echo 'test';}
