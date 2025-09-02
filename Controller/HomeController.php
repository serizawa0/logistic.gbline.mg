<?php 
class HomeController
{
    public function page_D_Accueil()
    {
        session_start();
        $model = new MyModel();
        $agents = $model->recepteur();
        while($agent = $agents->fetch())
        {
            if($agent['id_role'] == 1 && $agent['id_division'] == null)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 2 && $agent['id_division'] == 1)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 3 && $agent['id_division'] == 1)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 4 && $agent['id_division'] == 1)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 5 && $agent['id_division'] == 1)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 6 && $agent['id_division'] == null)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
             if($agent['id_role'] == 2 && $agent['id_division'] == 2)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 3 && $agent['id_division'] == 2)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 4 && $agent['id_division'] == 2)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 5 && $agent['id_division'] == 2)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 2 && $agent['id_division'] == 3)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 3 && $agent['id_division'] == 3)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 4 && $agent['id_division'] == 3)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
            if($agent['id_role'] == 5 && $agent['id_division'] == 3)
            {
                if($_SESSION['on'] == $agent['id_agent'])
                {
                    $view = new View();
                    $view->redirect('');
                }
            }
        }
    }
}