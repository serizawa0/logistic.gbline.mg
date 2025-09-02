<?php
class MyAutoload
{
    public static function start()
    {
        spl_autoload_register(array(__CLASS__, 'autoload'));
        $host = $_SERVER['HTTP_HOST'];
        $root = $_SERVER['DOCUMENT_ROOT'];
        // $root = __DIR__;
        // define('HOST', 'http://'.$host.'/home/vh/gbline/www/logistic.gbline.mg/');
        // define('ROOT', $root.'/home/vh/gbline/www/logistic.gbline.mg/');
        define('MODEL', 'Model/');
        define('VIEW', 'View/');
        define('CONTROLLER', 'Controller/');
        define('CLASSES', 'Classes/');
        // define('MODEL', 'Model/');
        // define('VIEW', 'View/');
        // define('CONTROLLER', 'Controller/');
        // define('CLASSES', 'Classes/');
        // define('ASSETS', '../assets/');
        define('ASSETS', 'layout/');
        define('IMAGES', 'images/');
        
        // echo MODEL;exit;
    }
    public static function autoload($class)
    {
        if(file_exists(MODEL.$class.'.php'))
        {
            include_once(MODEL.$class.'.php');
        }elseif(file_exists(CONTROLLER.$class.'.php'))
        {
            include_once(CONTROLLER.$class.'.php');
        }elseif(file_exists(CLASSES.$class.'.php'))
        {
            include_once(CLASSES.$class.'.php');
        }
    }
}