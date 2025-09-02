<?php
class MyController
{
    public function authentification()
    {
        session_start();
        if(isset($_SESSION['actif']))
        {
            
            $view = new View();
            $view->redirect('accueil');
        }else{
        $view = new View('login');
        $view->render();
        }   
      
    }
    public function connexion()
    {
        if(isset($_POST['submit']))
        {
            $model = new MyModel();
            $users = $model->session();
            
        if($users->rowCount() == 1)
        {
            
            $user = $users->fetch();
            session_start();
            $_SESSION['actif'] = $user['id_user'];
            $model = new MyModel();

            $pseudos = $model->select_pseudo();
            $pseudo = $pseudos->fetch();
            $p = $pseudo['pseudo'];
            
            $view = new View();
            $view->redirect('accueil');
            
        }else{
            echo '<script>alert("Informations incorrect");</script>';
            echo '<script>javascript:history.back()</script>';
        }
            
        }
    }
    
    public function deconnexion()
    {
        session_start();
        if(isset($_SESSION['actif']))
        {
            
            unset($_SESSION['actif']);
            if(session_destroy())
            {
                
                $view = new View();
                $view->redirect('login');
            }
        }
    }
    public function accueil()
    {
        session_start();
        if(!isset($_SESSION['actif']))
        {
            $view = new View();
            $view->redirect('login');

        }elseif(isset($_SESSION['actif'])){
            $model= new MyModel();
            // $model->stock_material();
            $pesonnels = $model->liste_pers();

            $pseudos = $model->select_pseudo();
            $pseudo = $pseudos->fetch();
            $p = $pseudo['pseudo'];
            $utilisateur = $pseudo['fonction'];
            $last_recent = $model->last_recent();
            // $images = $model->display_images();
            $view = new View('pages/accueil');
            $view->render(array('p'=>$p, 'utilisateur'=> $utilisateur,'personnels' => $pesonnels, 'last_recent'=>$last_recent));
        }
    }
    public function index()
    {
        session_start();
        if(!isset($_SESSION['actif']))
        {
            $view = new View();
            $view->redirect('login');
        }else{
            $view = new View();
            $view->redirect('accueil');
        }    
        
    }
    public function allTools()
    {
        session_start();
        $model = new MyModel();
        $actif = $_SESSION['actif'];
        $listes = $model->liste_tools($actif);
        $data = array();
        while($liste = $listes->fetch()){
            if($liste['statut']== "" OR $liste['statut'] == "sortie"){
            $data[] = $liste;
            }
        };
        echo json_encode($data);

    }
    public function insertCategorie()
    {
            session_start();
            
            $form_data = json_decode(file_get_contents('php://input'));
            
            // if(isset($data->ref,$data->designation,$data->marque,$data->couleur,$data->ref_gbl, $data->remarque,$data->categorie,$data->date_entree))
            // {
            $data = array();
            $error = array();
            if(empty($form_data->designation)){
                $error['errorDesignation'] = "Le champ désignation ne doit être vide!"; 
            }
            if(empty($form_data->date_entree)){
                $error['errorDate_entree'] = "Le champ date d'entrée ne doit être vide!"; 
            }
            if(empty($form_data->qte)){
                $error['errorQte'] = "Merci de préciser la quantité"; 
            }

            if(!empty($error))
            {
                 $data['error'] = $error;
            }else{
                $ref = $form_data->ref;
                $designation = $form_data->designation;
                $marque = $form_data->marque;
                $couleur = $form_data->couleur;
                $ref_gbl = $form_data->ref_gbl;
                $remarque = $form_data->remarque;
                $categorie = $form_data->categorie;
                $qte = $form_data->qte;
                $type_tool = $form_data->type_tool;
            // $id_user = $data->id_user;
                $date_entree = $form_data->date_entree;
                $model = new MyModel();
            $insertcategorie = $model->insertCategorie($ref,$designation,$marque,$couleur,$ref_gbl,$remarque,$categorie,$qte,$type_tool,$date_entree);
                // $data['message'] = "Enregistrement avec succès";
            }
            echo json_encode($data);
            // $ref = $data->ref;
            // $designation = $form_data->designation;
            // $marque = $form_data->marque;
            // $couleur = $form_data->couleur;
            // $ref_gbl = $form_data->ref_gbl;
            // $remarque = $form_data->remarque;
            // $categorie = $form_data->categorie;
            // // $id_user = $data->id_user;
            // $date_entree = $form_data->date_entree;
            
           
            // $model = new MyModel();
            // // $insertcategorie = $model->insertCategorie($ref,$designation,$marque,$couleur,$ref_gbl,$remarque,$categorie,$date_entree);
            // $insertcategorie = $model->insertCategorie($ref,$designation,$marque,$couleur,$ref_gbl,$remarque,$categorie,$date_entree);
            // echo "Insertion éffectuer";
            // }
            
    }
    public function materielParCat()
    {
        session_start();
        if(isset($_GET['id'])){
        $id = $_GET['id'];
        $model = new MyModel();
        $tools = $model->listes_materiel_parCat($id);
        $tool = $tools->fetchAll();
       
        echo json_encode($tool);
        $view = new View('pages/materiel');
        $view->render();
        }
    }
    public function materiels(){
        session_start();
        $view = new View('pages/materiel');
        $view->render();
    }
    public function suppTools()
    {
        session_start();
        $data = json_decode(file_get_contents("php://input"));
       
            $id= $data->id;
            
            $model = new MyModel();
            $insertcategorie = $model->suppTool($id);
            
            echo "suppréssion éffectuer";
        
    }
    // public function sortieMat()
    // {
    //     session_start();
    //     $form_data = json_decode(file_get_contents("php://input"));
    //     // $id_tool = $form_data->id;
    //     // $date_sortie = $form_data->dateSortie;
    //     // $lieu_depart = $form_data->lieuDepart;
    //     // $lieu_dest = $form_data->lieuDest;
    //     // $travaux = $form_data->travaux;
    //     // $nom_resp = $form_data->nomResp;
    //     // $obs = $form_data->obs;
    //     // $id_user = $_SESSION['actif'];
    //     $data = array();
    //     $error = array();
    //     if(empty($form_data->dateSortie))
    //     {
    //         $error['errorDateSortie'] = "La date de sortie ne doit être vide!";
    //     }

    //     if(empty($form_data->lieuDepart))
    //     {
    //         $error['errorLieuDepart'] = "Le Lieu de départ ne doit être vide!";
    //     }

    //     if(empty($form_data->lieuDest))
    //     {
    //         $error['errorLieuDest'] = "Le lieu de destination ne doit être vide!";
    //     }

    //     if(empty($form_data->travaux))
    //     {
    //         $error['errorTravaux'] = "Les Travaux à faire ne doivent être vide!";
    //     }

    //     if(empty($form_data->nomResp))
    //     {
    //         $error['errorNomResp'] = "Veuillez saisir le nom du responsable!";
    //     }

    //     if(empty($form_data->obs))
    //     {
    //         $error['errorObs'] = "Etat du matériel";
    //     }

    //     if(!empty($error))
    //     {
    //         $data['error'] = $error;
    //     }else{
    //         $data['message'] = "Approuvé";
    //     }
    //     // $model = MyModel();
    //     // $sortie = $model->sortieMat($id_tool,$date_sortie,$lieu_depart,$lieu_dest,$travaux,$nom_resp,$obs,$id_user);
    //   echo json_encode($data);
    // }
    public function toolById()
    {
        session_start();
        $form_data = json_decode(file_get_contents("php://input"));
        $id = $form_data->id;
        echo $id;
    }
    public function approuver()
    {
        session_start();
        if(isset($_POST['idTool'],$_POST['qte_sortie'],$_POST['date_sortie'],$_POST['lieu_depart'],$_POST['lieu_dest'],$_POST['travaux'],$_POST['nom_resp'],$_POST['obs']))
        {
            $idTool = $_POST['idTool'];
            $qte_sortie  = $_POST['qte_sortie'];
            // for ($i=0; $i < count($idTool) ; $i++) { 
            //     $id_tool = $idTool[$i].'</br>';
            // }
            // for ($i=0; $i < count($qte_sortie) ; $i++) { 
            //     $qteSortie = $qte_sortie[$i].'</br>';
            // }
            foreach ($idTool as $index => $idTools) {
                $_idTool = $idTools;
                $_qte_sortie = $qte_sortie[$index];
                $user = $_SESSION['actif'];
                
                
                // $_date_sortie = $_POST['date_sortie'][$index];
                // $_lieu_depart = $_POST['lieu_depart'][$index];
                // $_lieu_dest   = $_POST['lieu_dest'][$index];
                // $_travaux     = $_POST['travaux'][$index]; 
                // $_nom_resp    = $_POST['nom_resp'][$index];
                // $_obs         = $_POST['obs'][$index];
                
                $model = new MyModel();
                $selectTools = $model->selectTool($_qte_sortie,$_idTool);
                $quantite =$selectTools->fetch();
                $total = $quantite['quantite'] - $_qte_sortie;
                
                if($_qte_sortie > $quantite['quantite'])
                {
                    echo '<script>alert("Vérifier la quantité que vous avez saisir!");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('accueil?warning=1');
                }elseif($quantite['quantite'] <= 0){
                    echo '<script>alert("Vérifier la quantité que vous avez saisir!");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('accueil?warning=2');
                }elseif($_qte_sortie==0){
                    echo '<script>alert("Vérifier la quantité que vous avez saisir!");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('accueil?warning=3');
                }else{
               
                   
                    $insert_sortie = $model->insertion_sortie($_idTool,$_qte_sortie); 
                    $update = $model->update_tools_qte($_idTool,$total);
                   

                }
                
            }
            if($_qte_sortie > $quantite['quantite'])
            {
                echo '<script>alert("Vérifier la quantité que vous avez saisir!");</script>';
                // echo '<script>javascript:history.back()</script>';
                $view = new View();
                $view->redirect('accueil?warning=1');
            }elseif($quantite['quantite'] <= 0){
                echo '<script>alert("Vérifier la quantité que vous avez saisir!");</script>';
                // echo '<script>javascript:history.back()</script>';
                $view = new View();
                $view->redirect('accueil?warning=2');
            }elseif($_qte_sortie==0){
                echo '<script>alert("Vérifier la quantité que vous avez saisir!");</script>';
                // echo '<script>javascript:history.back()</script>';
                $view = new View();
                $view->redirect('accueil?warning=3');
            }else{
           
               
                $view = new View();
                $view->redirect('accueil'); 

            }
            
                
            
            // $insert_sortie = $model->insertion_sortie($datas_str);
            // echo "success";
            // $base = new Database();
            
            // echo "INSERT into sortie(date_sortie,lieu_depart,destination,travaux_a_faire,nom_responsable,obs_sortie,quantite_sortie,id_tool,id_user) values ($datas_str)";
            // echo "UPDATE tools set statut="'.$.'"  "
        }
    }
    public function sortie()
    {
        session_start();
        $model = new MyModel();
        $pseudos = $model->select_pseudo();
        $pseudo = $pseudos->fetch();
        $personnels = $model->liste_pers();
        $p = $pseudo['pseudo'];
        $utilisateur = $pseudo['fonction'];
        $view = new View('pages/sortie');
        $view->render(array('p'=>$p, 'utilisateur' =>$utilisateur, 'personnels' =>$personnels));
    }
    public function sortieMat()
    {
        session_start();
        if(isset($_SESSION['actif'])){
        $model = new MyModel();
        $liste_sorties = $model->sortieMat();
        $liste_sortie = $liste_sorties->fetchAll();
        
        echo json_encode($liste_sortie);
        }else{
            $view = new View();
            $view->redirect('login');
        }

    }
    public function retour()
    {
        session_start();
        if(isset($_SESSION['actif'])){
            $model = new MyModel();
            $pseudos = $model->select_pseudo();
            $pseudo = $pseudos->fetch();
            $p = $pseudo['pseudo'];
            $view = new View('pages/entree');
            $view->render(array('p'=>$p));
        }else{
            $view = new View();
            $view->redirect('login');
        }
    }
    public function retourMat()
    {
        session_start();
        if(isset($_SESSION['actif'])){
            $model = new MyModel();
            $pseudos = $model->select_pseudo();
            $pseudo = $pseudos->fetch();
            $p = $pseudo['pseudo'];
            $view = new View('pages/entree');
            $view->render(array('p'=>$p));
        }else{
            $view = new View();
            $view->redirect('login');
        }
    }
    public function envoyer()
    {
        session_start();
        if(isset($_POST['idTool'],$_POST['idSortie'],$_POST['qte_retour'],$_POST['date_retour'],$_POST['lieu_dest'],$_POST['nom_resp'],$_POST['obs']))
        {
           
            $qte_sortie  = $_POST['qte_retour'];
            $idSortie = $_POST['idSortie'];
            $idTool = $_POST['idTool'];
            // for ($i=0; $i < count($idTool) ; $i++) { 
            //     $id_tool = $idTool[$i].'</br>';
            // }
            // for ($i=0; $i < count($qte_sortie) ; $i++) { 
            //     $qteSortie = $qte_sortie[$i].'</br>';
            // }
            foreach ($idSortie as $index => $idTools) {
                $idSortie = $idTools;
                $_qte_sortie = $qte_sortie[$index];
                $_idTool = $idTool[$index];
                $user = $_SESSION['actif'];
                
                
                // $_date_sortie = $_POST['date_sortie'][$index];
                // $_lieu_depart = $_POST['lieu_depart'][$index];
                // $_lieu_dest   = $_POST['lieu_dest'][$index];
                // $_travaux     = $_POST['travaux'][$index]; 
                // $_nom_resp    = $_POST['nom_resp'][$index];
                // $_obs         = $_POST['obs'][$index];
                
                $model = new MyModel();
                $selectTools = $model->selectElementRetour($_qte_sortie,$idSortie);
                $selectForUpdate = $model->selectForUpdate($_qte_sortie,$idSortie,$_idTool);
                
                $quantite =$selectTools->fetch();
                $qte_update = $selectForUpdate->fetch();
                $total = $quantite['quantite_sortie'] - $_qte_sortie;
                $stock = $qte_update['quantite'] + $_qte_sortie;
                // echo $_idTool.'</br>';
                // echo $stock.'</br>';
                // echo $total;exit;
                if($_qte_sortie > $quantite['quantite_sortie'])
                {
                    echo '<script>alert("Vérifier la quantité que vous avez saisir");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('sortie.html?warning=1');
                }elseif($quantite['quantite_sortie'] < 0){
                    echo '<script>alert("Vérifier la quantité");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('sortie.html?warning=2');
                }elseif($_qte_sortie == 0){
                    echo '<script>alert("Vérifier la quantité!");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('sortie.html?warning=3');
                }else{
               
                   
                    $insert_sortie = $model->insertion_retour($idSortie,$_qte_sortie); 
                    $update = $model->update_tools_qte_stok($idSortie,$stock,$_idTool);
                    $update_qte_sortie = $model->update_qte_sortie($total,$idSortie);
                   

                }
                
            }
            
                if($_qte_sortie > $quantite['quantite_sortie'])
                {
                    echo '<script>alert("Vérifier la quantité que vous avez saisir!");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('sortie.html');
                }elseif($quantite['quantite_sortie'] == 0){
                    echo '<script>alert("Vérifier la quantité!");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('sortie.html');
                }elseif($_qte_sortie == 0){
                    echo '<script>alert("Vérifier la quantité!");</script>';
                    // echo '<script>javascript:history.back()</script>';
                    $view = new View();
                    $view->redirect('sortie.html');
                }else{
               
                   
                    $view = new View();
                    $view->redirect('retour.html'); 
                }
            
            // $insert_sortie = $model->insertion_sortie($datas_str);
            // echo "success";
            // $base = new Database();
            
            // echo "INSERT into sortie(date_sortie,lieu_depart,destination,travaux_a_faire,nom_responsable,obs_sortie,quantite_sortie,id_tool,id_user) values ($datas_str)";
            // echo "UPDATE tools set statut="'.$.'"  "
        }
    }
    public function liste_retour()
    {
        session_start();
        if(isset($_SESSION['actif'])){
        $model = new MyModel();
        $listes = $model->liste_retour();
        // $liste_retour = $listes_retours->fetchAll();
        $data = array();
        while($liste = $listes->fetch()){
            $data[] = $liste;
        };
        
        echo json_encode($data);
        }else{
            $view = new View();
            $view->redirect('login');
        }
    }
    public function historique()
    {
        session_start();
        if(isset($_SESSION['actif'])){
        $model = new MyModel();
        $listes = $model->historique();
        // $liste_retour = $listes_retours->fetchAll();
        $data = array();
        while($liste = $listes->fetch()){
            $data[] = $liste;
        };
        
        echo json_encode($data);
        }else{
            $view = new View();
            $view->redirect('login');
        }
    }
    public function page_historique()
    {
        session_start();
        if(isset($_SESSION['actif'])){
            $model = new MyModel();
            $pseudos = $model->select_pseudo();
            $pseudo = $pseudos->fetch();
            $p = $pseudo['pseudo'];
            $view = new View('pages/historique');
            $view->render(array('p'=>$p));
        }else{
            $view = new View();
            $view->redirect('login');
        }
    }
    public function process()
    {
       if(isset($_POST['submit']))
       {
        $imageCount = count($_FILES['image']['name']);
        for($i=0; $i<$imageCount; $i++)
        {
            $idTool = $_POST['idTool'];
            // echo $idTool.'</br>';
            $imageName = $_FILES['image']['name'][$i];
            $imageTempName = $_FILES['image']['tmp_name'][$i];
            $targetPath = IMAGES.'uploads/'.$imageName;
            if(move_uploaded_file($imageTempName, $targetPath)){
                $model = new MyModel();
                $insert_image = $model->insert_image($idTool,$imageName);
            }
            
        }
            if($insert_image)
            {
                $view = new View();
                $view->redirect('upload_file?idTool='.$idTool.'&result=success');
            }else{
                $view = new View();
                $view->redirect('upload_file?idTool='.$idTool.'&result=error');
            }
       }
        
    }
    public function upload_file()
    {
        session_start();
        if(isset($_SESSION['actif'])){
            if(isset($_GET['idTool'],$_GET['designation']))
            {
                $model = new MyModel();
                $pseudos = $model->select_pseudo();
                $pseudo = $pseudos->fetch();
                $p = $pseudo['pseudo'];
                $designation = $_GET['designation'];
                $idTool = $_GET['idTool'];
                $utilisateur = $pseudo['fonction'];
                $images = $model->display_images($idTool);
                $view = new View('pages/upload_file');
                $view->render(array('p'=>$p,'designation' => $designation, 'idTool' => $idTool, 'images'=>$images, 'utilisateur' => $utilisateur));
            }
        }else{
            $view = new View();
            $view->redirect('login');
        }
    }
    
}