<?php

class Database{
    
    private $host;
    private $utilisateur;
    private $mdp;
    private $database;
    private $db;
    public  function __construct($host = 'localhost', $utilisateur = 'gbline', $mdp= 'f8c5d10', $database = 'gbline'){
        
            $this->host = $host;
            $this->utilisateur = $utilisateur;
            $this->mdp = $mdp;
            $this->database = $database;
        
        try{
        $this->db = new PDO('mysql:host='.$this->host.';dbname='.$this->database, $this->utilisateur, $this->mdp);
            // die('Connection à la base réusi!');
        }catch(PDOException $e){
        // die('<h2 style="color:red;">Imposible de se connecter à la base de donnée</h2>');exit;
        echo '<pre>';
         echo $e ;
        }
         

    }
    // private function getPDO(){
    //     $db = new PDO();

    // }
    // public function query($sql, array $attributs = null)
    public function query($sql, array $data = null)
    {
        
        if($data !== null)
        {
            $query = $this->db->prepare($sql);
            $query->execute($data);
            return $query;
        }else{
             $req = $this->db->query($sql);
             return $req;
        }
    }
   
    
}


?>