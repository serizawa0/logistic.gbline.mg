<?php

class Routeur
{
    private $request;
    private $routes = [
                        '' => ['controller' => 'MyController', 'method' => 'index' ],
                        'navbar.html' => ['controller' => 'MyController', 'method' => 'navbar'],
                        'login' => ['controller' => 'MyController', 'method' => 'authentification'],
                        'connexion' => ['controller' => 'MyController', 'method' => 'connexion'],
                        'deconnexion' => ['controller' => 'MyController', 'method' => 'deconnexion'],
                        'accueil' => ['controller' => 'MyController', 'method' => 'accueil'],
                        'tools.html' => ['controller' => 'MyController', 'method' => 'allTools'],
                        'insertCategorie' => ['controller' => 'MyController', 'method' => 'insertCategorie'],
                        'Materiel_par_categorie.html' => ['controller' => 'MyController', 'method' => 'materielParCat'],
                        'materiels.html' => ['controller' => 'MyController', 'method' => 'materiels'],
                        'suppTools.html' => ['controller' => 'MyController', 'method' => 'suppTools'],
                        'sortieMat.html' => ['controller' => 'MyController', 'method' => 'sortieMat'],
                        'toolById' => ['controller' => 'MyController', 'method' => 'toolById'],
                        'approuver' => ['controller' => 'MyController', 'method' => 'approuver'],
                        'sortie.html' => ['controller' => 'MyController', 'method' => 'sortie'],
                        'retourMat.html' => ['controller' => 'MyController', 'method' => 'retourMat'],
                        'retour.html' => ['controller' => 'MyController', 'method' => 'retour'],
                        'envoyer' => ['controller' => 'MyController', 'method' => 'envoyer'],
                        'liste_retour.html' => ['controller' => 'MyController', 'method' => 'liste_retour'],
                        'historique.html' => ['controller' => 'MyController', 'method' => 'historique'],
                        'historique_page.html' => ['controller' => 'MyController', 'method' => 'page_historique'],
                        'process' => ['controller' => 'MyController', 'method' => 'process'],
                        'upload_file' => ['controller' => 'MyController', 'method' => 'upload_file'],
                    ];
    public function __construct($request)
    {
        
        $this->request = $request;
    }
    public function renderController()
    {
        $request = $this->request;
        $routes  = $this->routes;
        if(key_exists($request, $routes))
        {
            $controller = $routes[$request]['controller'];
            $method     = $routes[$request]['method'];
            $currentController = new $controller();
            $currentController->$method();
        }else{
            echo '404';
        }
    }
}