<?php
class MyFunction
{
    private $tache;
    
    public function __construct($tache)
    {
        $this->tache = $tache;
       
    }
    public function condition()
    {
        $tache = $this->tache;
        $type = '';
        $type_date = '';
        $type_r = '';
        if($tache == 'rejet')
        {
            $color = 'text-danger';
            $ccp = '';
            $bordereau = '';
            $fiches = '';
            $decision_cpr = '';
            $decision_crcm = '';
            $type_r = 'text';
            $type = 'hidden';
            $type_date = 'hidden';
            $rejet = '<input type="radio" name="etats" value="lettre_rejet" id="lettre_s"> <label for="lettre_s">LETTRE DE REJET</label><br>';
        }elseif($tache == 'approuver'){
            $color = 'text-dark';
            $ccp = "";
            $bordereau = '';
            $rejet = '';
            $decision_crcm = '<input type="radio" name="etats" value="CRCM" id="CRCM"> <label for="CRCM">DECISION CRCM</label><br>';
            $decision_cpr = ' <input type="radio" name="etats" value="CPR" id="CPR"> <label for="CPR">DECISION CPR</label><br>';
            $fiches = '<input type="radio" name="etats" value="fiche" id="fiche"> <label for="fiche">FICHE DE RAPPEL</label><br>';
        }else{
            $color = 'text-primary';
            $ccp = '<input type="radio" name="etats" value="ccp" id="ccp"> <label for="ccp">DEMANDE CCP</label><br>';
            $bordereau = '<input type="radio" name="etats" value="bordereau" id="bordereau"> <label for="bordereau">BORDEREAU D\'ENVOI</label><br>';
            $rejet = '';
            $fiches = '';
            $decision_cpr = '';
            $decision_crcm = '';
            $type = 'text';
            $type_date = 'date';
            $type_r = 'hidden';
        }
    }
}