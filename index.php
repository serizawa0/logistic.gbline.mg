<?php
    ini_set('display_errors', 1);
    ini_set('display_startup_errors', 1);
    error_reporting(E_ALL);	
    include_once('_config.php');
    // $root = $_SERVER['DOCUMENT_ROOT'];
    // echo $root.'/model/';exit;
$url = '';
// if(isset($_GET['url']))
// {
    // $host = __DIR__;
    // echo $host;exit;
    $request = $_GET['url'];
    $basePath = 'GBLLogistic/';

    MyAutoload::start();
    $routeur = new Routeur($request);
    $routeur->renderController();
// }else{ echo 'test';}
