<?php
class MyModel
{
    public function session()
    {
        $db = new Database();
        
        $pseudo = $_POST['pseudo'];
        $mdp = md5($_POST['mdp']);
        $users = $db->query('SELECT * from user where pseudo = ? and mdp=?', array($pseudo,$mdp));
        // $users->execute(array($pseudo,$mdp));
        return $users;
    }
    public function select_pseudo()
    {
        $db = new Database();
        $id = $_SESSION['actif'];
        $pseudos = $db->query('SELECT * from user where id_user=?', array($id));
        return $pseudos;
    }
    
    public function liste_tools($actif)
    {
        $on = $actif;
        $db = new Database();
        $listes = $db->query('SELECT t.id_tool,t.ref,t.designation,t.marque,t.couleur,t.ref_gbl,t.remarque,t.quantite,t.categorie,t.type_tool,t.id_user,t.date_entree,t.date_modification,t.statut,id_modificateur,u.pseudo as emetteur,us.pseudo as recepteur ,u.id_user,us.id_user
         from tools t left join user u on t.id_user=u.id_user left join user us on t.id_modificateur = us.id_user  where t.id_user =u.id_user and t.id_modificateur =us.id_user or t.id_modificateur=u.id_user and t.id_user=us.id_user or t.id_user=u.id_user  order by id_tool desc');
        return $listes;
    }
    public function insertCategorie($ref,$designation,$marque,$couleur,$ref_gbl,$remarque,$categorie,$qte,$type_tool,$date_entree)
    {
        $db = new Database();
            $_ref = $ref;
            $_designation = $designation;
            $_marque = $marque;
            $_couleur = $couleur;
            $_ref_gbl = $ref_gbl;
            $_remarque = $remarque;
            $_categorie = $categorie;
            $_qte = $qte;
            $_type_tool = $type_tool;
            $id_user = $_SESSION['actif'];
            $_date_entree = $date_entree;
            
        $insert = $db->query('INSERT into tools(ref,designation,marque,couleur,ref_gbl,remarque,categorie,id_user,date_entree,quantite,type_tool) values (?,?,?,?,?,?,?,?,?,?,?)', 
        array($_ref,
            $_designation,
            $_marque,
            $_couleur,
            $_ref_gbl,
            $_remarque,
            $_categorie,
            $id_user,
            $_date_entree,
            $_qte,
            $_type_tool
           
            ));
        return $insert;
    }
    public function listes_materiel_parCat($id)
    {
        $db = new Database();
        $id_cat = $id;
       
        $tools = $db->query('SELECT * from tools tol join etat e join types ty join categorie ca on tol.id_etat=e.id_etat and tol.id_type=ty.id_type and tol.id_cat=ca.id_cat where tol.id_cat=? ', array($id_cat));
        return $tools;
    }
    public function suppTool($id)
    {
        $db = new Database();
        $_id = $id;
        $id_user = $_SESSION['actif'];
        $statut = "supprime";
        $supTool = $db->query('UPDATE tools set statut =? , id_suppr=? where id_tool=?', array($statut,$id_user,$_id));
        return $supTool;
    }
    // public function sortieMat($id_tool,$date_sortie,$lieu_depart,$lieu_dest,$travaux,$nom_resp,$obs,$id_user)
    // {
    //     $db = new Database();
    //     // $_idTool = $id_tool;
    //     $_date_sortie = $date_sortie;
    //     $_lieu_depart = $lieu_depart;
    //     $_lieu_dest = $lieu_dest;
    //     $_travaux = $travaux;
    //     $_nom_resp = $nom_resp;
    //     $_obs = $obs;
    //     $_idUser = $id_user;
    //     $sortie_materiel = $db->query('INSERT into sortie(date_sortie,lieu_depart,destination,travaux_a_faire,nom_resp,observation_s,id_user) values (?,?,?,?,?,?,?,?)',
    //         array($_date_sortie,
    //             $_lieu_depart,
    //             $_lieu_dest,
    //             $_travaux,
    //             $_idTool,
    //             $_nom_resp,
    //             $_obs,
    //             $_idUser)
    //     );
    //     return $sortie_materiel;
    // }
    public function selectTool($_qte_sortie,$_idTool)
    {
        $qte = $_qte_sortie;
        $idT = $_idTool;
        $base = new Database();
        $select = $base->query('SELECT * from tools where id_tool=?', array($idT));
        return $select;
    }
    public function insertion_sortie($_idTool,$_qte_sortie)
    {
        // echo '<div style="background-color:green;">'.$_idTool.'</div></br>';
        // echo $date_sortie.'</br>';
        // echo $lieu_depart.'</br>';
        $base = new Database();
       
        // foreach ($_idTool as $key => $idTools) {
            $id = $_idTool;
            $qte_sortie = $_qte_sortie;
            $date_s = $_POST['date_sortie'];
            $lieu_dep = $_POST['lieu_depart'];
            $lieu_destination = $_POST['lieu_dest'];
            $trav = $_POST['travaux'];
            $nom_re = $_POST['nom_resp'];
            $observation = $_POST['obs'];
            $user = $_SESSION['actif'];
            // $data = array($id,$qte_sortie,$date_s,$lieu_dep,$lieu_destination,$trav,$nom_re,$observation,$user);
            // var_dump($data); 
            // $insert = $base->query('INSERT into sortie(date_sortie,lieu_depart,destination,travaux_a_faire,nom_responsable,obs_sortie,quantite_sortie,id_tool,id_user) values(?,?,?,?,?,?,?,?,?)', array());
            // return $insert;
            
            $sortie = $base->query('INSERT into sortie(date_sortie,lieu_depart,destination,travaux_a_faire,nom_responsable,obs_sortie,quantite_sortie,id_tool,id_user) values(?,?,?,?,?,?,?,?,?)', array($date_s,$lieu_dep,$lieu_destination,$trav,$nom_re,$observation,$qte_sortie,$id,$user));
            return $sortie;
                // echo "INSERT into sortie(date_sortie,lieu_depart,destination,travaux_a_faire,nom_responsable,obs_sortie,quantite_sortie,id_tool,id_user) values(?,?,?,?,?,?,?,?,?)', array($data)";
        // }
        
    }
   
    public function update_tools_qte($_idTool,$total)
    {
        $base = new Database();
        // foreach ($_idTool as $key => $_idTools) {
            $id = $_idTool;
            $stock = $total;
            $statut = "sortie";
            $update_tools_qte= $base->query('UPDATE tools set statut=?, quantite=? where id_tool=? ', array($statut,$stock,$id));
            return $update_tools_qte;
        // }
        
        
        // echo '<div style="background-color:red;">'.$total.'</div></br>';
    }
    public function sortieMat()
    {
        // $on = $actif;
        $db = new Database();
        $listes = $db->query('SELECT * from sortie s left join tools t on s.id_tool = t.id_tool left join user u on u.id_user=s.id_user where s.id_tool=t.id_tool order by id_sortie desc');
        return $listes;
    }
    public function selectElementRetour($_qte_sortie,$idSortie)
    {
        $qte = $_qte_sortie;
        
        $idS = $idSortie;
        $base = new Database();
        $select = $base->query('SELECT * from sortie where id_sortie=?', array($idS));
        return $select;
    }
    public function insertion_retour($idSortie,$_qte_sortie)
    {
        $base = new Database();
       
      
            $id = $idSortie;
            $qte_sortie = $_qte_sortie;
            $date_r = $_POST['date_retour'];
            // $lieu_dep = $_POST['lieu_depart'];
            $lieu_destination = $_POST['lieu_dest'];
            // $trav = $_POST['travaux'];
            $nom_re = $_POST['nom_resp'];
            $observation = $_POST['obs'];
            $user = $_SESSION['actif'];
        
            
            $sortie = $base->query('INSERT into retour(date_retour,destination_r,nom_resp_r,obs_retour,qte_retour,id_sortie,id_user) values(?,?,?,?,?,?,?)', array($date_r,$lieu_destination,$nom_re,$observation,$qte_sortie,$id,$user));
            return $sortie;
    }
    public function liste_retour()
    {
        $base = new Database();
        $liste = $base->query('SELECT * from retour re left join sortie so on re.id_sortie=so.id_sortie left join tools tol on so.id_tool=tol.id_tool left join user u on re.id_user=u.id_user');
        return $liste;
    }
    public function historique()
    {
        $base = new Database();
        $liste = $base->query('SELECT * from tools tol left join sortie so on tol.id_tool=so.id_tool left join retour re on so.id_sortie=re.id_sortie left join user u on tol.id_user=u.id_user order by so.date_sortie desc');
        return $liste;
    }
    public function selectForUpdate($_qte_sortie,$idSortie,$idTool)
    {
        $base = new Database();
        $update = $base->query('SELECT * from tools t join sortie s on t.id_tool = s.id_tool where t.id_tool=? ', array($idTool));
        return $update;
    }
    public function update_tools_qte_stok($idSortie,$stock,$_idTool)
    {
        $base = new Database();
        $update_stock = $base->query('UPDATE tools set quantite=? where id_tool=? ', array($stock,$_idTool));
        return $update_stock;
    }
    public function update_qte_sortie($total,$idSortie)
    {
        $base = new Database();
        $update_total = $base->query('UPDATE sortie set quantite_sortie=? where id_sortie=? ', array($total,$idSortie));
        return $update_total;
    }
    public function liste_pers()
    {
        $base = new Database();
        $pers = $base->query('SELECT * from personnels_liste order by nom_et_prenom ');
        return $pers;   
    }
    public function insert_image($idTool,$imageName)
    {
        $base = new Database();
        $images = $base->query('INSERT into images(nom_image,img_tool,creer_le) values (?,?,NOW()) ', array($imageName,$idTool));
        return $images;
    }
    public function display_images($idTool)
    {
        $base = new Database();
        $display_img = $base->query('SELECT * from tools tol left join images img on tol.id_tool=img.img_tool where tol.id_tool =?', array($idTool));
        return $display_img;
    }
    public function images($idTool)
    {
        $base = new Database();
        $img = $base->query('SELECT * from tools tol left join images img on tol.id_tool=img.img_tool where tol.id_tool =?', array($idTool));
        return $img;
    }
    public function last_recent()
    {
        $db = new Database();
        $last_recent = $db->query('SELECT t.id_tool,t.ref,t.designation,t.marque,t.couleur,t.ref_gbl,t.remarque,t.quantite,t.categorie,t.type_tool,t.id_user,t.date_entree,t.date_modification,t.statut,id_modificateur,u.pseudo as emetteur,us.pseudo as recepteur ,u.id_user,us.id_user
         from tools t left join user u on t.id_user=u.id_user left join user us on t.id_modificateur = us.id_user  where t.id_user =u.id_user and t.id_modificateur =us.id_user or t.id_modificateur=u.id_user and t.id_user=us.id_user or t.id_user=u.id_user  order by id_tool desc LIMIT 5');
        return $last_recent;
    }
}