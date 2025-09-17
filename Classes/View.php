<?php

class View
{
    private $template;
    public function __construct($template = null)
    {
        $this->template = $template;
    }
    
    public function render($params = array())
    {
        extract($params);
        
        $template = $this->template;
        if($template == 'login')
        {
            include_once(VIEW.'style/style.php');
            include_once(VIEW.'login.php');
        }else{
        ob_start();
        include_once(VIEW.'style/style.php');
        include(VIEW.$template.'.php');
        $contenu = ob_get_clean();
        include_once(VIEW.'main.php');
        }
    }
    
    public function redirect($page)
    {
        
        header('location: /GBLLogistic/index.php?url='.$page);
        exit;
    }
}
