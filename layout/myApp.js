var app = angular.module('app_liste_materiel', []);
  app.controller('materiel_controller',  function($scope,$http,$interval){
      $scope.displayTools = function(){
        $http.get("tools.html").success(function(data){
        $scope.tools = data;
        console.log(data);
        });
      }

      // $scope.displayTools = function()
      // {
      //   $http.get("Materiel_par_categorie.html").success(function(data){
      //       $scope.tools = data;
      //       console.log(data);
      //   });
      // }
      $interval(function(){
        // $scope.displayTools();
      },5000);

      $scope.insertCategorie = function(){
        // $scope.insert = {};
       $http({
        method:"POST",
        url: "insertCategorie",
        data: {
                  'ref':$scope.ref,
                  'designation':$scope.designation,
                  'marque':$scope.marque,
                  'couleur':$scope.couleur,
                  'ref_gbl':$scope.ref_gbl,
                  'remarque':$scope.remarque,
                  'categorie':$scope.categorie,
                  'date_entree':$scope.date_entree
              }
       }).success(function(data){
       
        if(data.error){
          $scope.errorDesignation = data.error.errorDesignation;
          $scope.errorDate_entree = data.error.errorDate_entree;
          $scope.insertSuccess = null;
          console.log(data);
        }else{
          $scope.errorDesignation = null;
          $scope.errorDate_entree = null;
          $scope.insertSuccess = data.message;
          $scope.insertSuccess = "Enregistrement avec succès";
          console.log(data);
          $scope.ref = null;
          $scope.designation = null;
          $scope.marque = null;
          $scope.couleur = null;
          $scope.ref_gbl = null;
          $scope.remarque = null;
          $scope.categorie = null;
          $scope.date_entree = null;
          $scope.displayTools();
        }
       }); 
        // if($scope.designation == null){
        //   alert('Le champ designation ne doit être vide!');
        // }else{
        //   $http({
        //         method:"POST",
        //         url:"insertCategorie",
        //         data:{
        //           'ref':$scope.ref,
        //           'designation':$scope.designation,
        //           'marque':$scope.marque,
        //           'couleur':$scope.couleur,
        //           'ref_gbl':$scope.ref_gbl,
        //           'remarque':$scope.remarque,
        //           'categorie':$scope.categorie,
        //           'date_entree':$scope.date_entree
        //         }
        //         }).success(function(data) {
        //        alert("Enregistrement réusi.");
        //         $scope.nomCat = null;  
        //       });
        //   $scope.displayTools();
        // }
       
      }
      $scope.close = function(){
        $('#close').hide();
      }
      $scope.suppTool = function(id)
      {
        if(confirm("Êtes-vous sûr?")){
          $http({
              method: "POST",
              url: "suppTools.html",
              data:{'id':id},
              }).success(function(data){
              alert(data);
              $scope.displayTools();
          });
        }
      }
      
      $scope.sortieMat = function(){
       $http({
        method:"POST",
        url: "sortieMat.html",
        data: {
          'dateSortie': $scope.dateSortie,
          'lieuDepart': $scope.lieuDepart,
          'lieuDest': $scope.lieuDest,
          'travaux': $scope.travaux,
          'nomResp': $scope.nomResp,
          'obs': $scope.obs,
        }
       }).success(function(data){
        if(data.error){
          $scope.errorDateSortie = data.error.errorDateSortie;
          $scope.errorLieuDepart = data.error.errorLieuDepart;
          $scope.errorLieuDest = data.error.errorLieuDest;
          $scope.errorTravaux = data.error.errorTravaux;
          $scope.errorNomResp = data.error.errorNomResp;
          $scope.errorObs = data.error.errorObs;
          $scope.successSortie = null;
          console.log(data);
        }else{
          $scope.errorDateSorie =null;
          $scope.errorLieuDepart = null;
          $scope.errorLieuDest = null;
          $scope.errorTravaux = null;
          $scope.errorNomResp = null;
          $scope.errorObs = null;
          $scope.successSortie = data.message;
          console.log(data);
        }
       }); 
      }
      $scope.todoList = [{todoText:'test'}];
      $scope.todoAdd = function(){
        $scope.totoList.push({todoText:$scope.todoInput, done:false});
        $scope.todoInput = "";

      };
     
  }); 