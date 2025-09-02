<div class="container-fluid" ng-app="app_liste_materiel" ng-controller="materiel_controller">
  <div class="row mt-3">
    <div class="col-12 col-lg-9">
      <div style="border-bottom: 1px solid grey;">
        <header class="navbar navbar-expand-md navbar-light bg-dark-purple">
    
          <span class="navbar-text" style="color: #EAE0D5;"><label for="" style="color:#0D0221;">All Tools</label></span>
          <button class="navbar-toggler" data-toggle="collapse" data-target="#navbar-content">
            <span class="navbar-toggler-icon"></span>
          </button>
          <div class="collapse navbar-collapse" id="navbar-content">
            <form action="" method="POST" class="ml-2">
                <!-- <div class="input-group">
                  <input type="text" name="re" ng-model="recherche" placeholder="Rechercher..." class="form-control">
                  <div class="input-group_append">
                    <div class="btn btn-primary">Recherche</div>
                  </div>
                </div> -->
                <div class="search">
 				        	<label>
 				        		<input type="text" name="re" ng-model="recherche" placeholder="Search... " name="">
 				        		<ion-icon name="search-outline">search</ion-icon>
 				        	</label>

                   
 				        	
 				        </div>

            </form>
            <div>
                <?php if($utilisateur == "admin"){?>
                  <a href="" class="nav-link" data-toggle="modal" data-target="#ajoutModal" style="color: #2a2185;" title="Add new tool"><strong><ion-icon name="add-circle-outline" style="font-size:30px;"></ion-icon>
</strong></a>
                <?php }elseif($utilisateur != ""){ echo "";} ?>
            </div>

            <div class="search">
              <!-- <ion-icon name="filter-circle-outline"></ion-icon> -->
              <select name="" id="" ng-model="recherche" class="mb-2">
                <option value="">ALL TOOLS</option>
                <option value="GRAVITY-TOOLS">GRAVITY-TOOLS</option>
                <option value="CONSOMMABLE">CONSOMMABLE</option>
              </select>
            </div>
            <nav class="ml-auto">
              <ul class="navbar-nav">
                <!-- <li class="nav-item mr-2">
                  <a class="nav-link btn bg-light" href="allTools" ><Strong>Tout les matériels</Strong></a>
                </li> -->
                <li class="nav-item">
                  
                  <div class="modal" id="ajoutModal">
                    <div class="modal-dialog">
                      <div class="modal-content">
                        <div class="modal-header">
                          <h1 class="h5">Ajouter</h1>
                          <button class="close" data-dismiss="modal">&times;</button>
                        </div>
                        <div class="modal-body">
                          
                          <form id="insertCat" name="insert" >
                            <div class="form-group">
                              <label for="ref">Reférence</label>
                              <input  type="text" class="form-control" name="ref" id="ref" ng-model="ref"   placeholder="reférence...">
                              
                            </div>

                            <div class="form-group">
                              <label class="text-danger" ng-show="errorDesignation"> {{ errorDesignation }}</label><br>
                              <label for="designation">Designation</label>
                              <input  type="text" class="form-control" name="designation" id="designation" ng-model="designation"   placeholder="Désignation...">
                              
                            </div>

                            <div class="form-group">
                              <label for="marque">Marque</label>
                              <input  type="text" class="form-control" name="marque" id="marque" ng-model="marque"   placeholder="Marque ...">
                              
                            </div>

                            <div class="form-group">
                              <label for="couleur">Couleur</label>
                              <input  type="text" class="form-control" name="couleur" id="couleur" ng-model="couleur"   placeholder="Couleur ...">
                              
                            </div>

                            <div class="form-group">
                              <label for="ref_gbl">Reférence GBL</label>
                              <input  type="text" class="form-control" name="ref_gbl" id="ref_gbl" ng-model="ref_gbl"   placeholder="Reférence GBL  ...">
                              
                            </div>

                            <div class="form-group">
                              <label for="remarque">Remarque</label><br>
                              <textarea name="remarque" ng-model="remarque" id="ramarque" cols="30" rows="2" class="form-control"></textarea>
                              
                            </div>

                            <div class="form-group">
                              <label for="ref_gbl">Catégories: </label>
                              <select name="categorie" ng-model="categorie" class="form-control" id="categorie">
                                <option value="PINCE">PINCE</option>
                                <option value="MACHINE">MACHINE</option>
                                <option value="PRECEUSE MAGNETIQUE">PERCEUSE</option>
                                <option value="CLE">CLé</option>
                                <option value="SCIE">SCIE</option>
                                <option value="BROSSE">BROSSE</option>
                                <option value="APPAREIL DE MESURE">APPAREIL DE MESURE</option>
                                <option value="TESTER">TESTER</option>
                                <option value="BIDON">BIDON</option>
                                <option value="BONBONNE">BONBONNE</option>
                                <option value="CITERNE">CITERNE</option>
                                <option value="CLE DYNAMOMETRIQUE">CLE DYNAMOMETRIQUE</option>
                                <option value="POULIE">POULIE</option>
                                <option value="BOLD CHOC">BOLD CHOC</option>
                                <option value="MEULEUSE">MEULEUSE</option>
                                <option value="PERCEUSE">PERCEUSE</option>
                                <option value="PERCEUSE">ENERGY</option>
                                <option value="BATTERY">BATTERY</option>
                                <option value="CLIMBING-KIT">CLIMBING-KIT</option>
                                <option value="RESCUE-KIT">RESCUE-KIT</option>
                                <option value="RIGGING-KIT">RIGGIG-KIT</option>
                              </select>
                              
                            </div>
                            
                            <div class="form-group">
                            <label class="text-danger" ng-show="errorQte"> {{ errorQte }}</label><br>
                              <label for="qte">Quantité:</label>
                              <input  type="text" class="form-control" name="qte" id="qte" ng-model="qte"   placeholder="quantité ...">
                              
                            </div>
                            
                            <div class="form-group">
                              <label for="type_tool">Types: </label>
                              <select name="type_tool" ng-model="type_tool" class="form-control" id="type_tool">
                                <option value="OUTILLAGE">Outillage</option>
                                <option value="OUTILLAGE-CHARGEABLE">Outillage-Chargeable</option>
                                <option value="OUTILLAGE-ELECTRIQUE">Outillage-Eléctrique</option>
                                <option value="EQUIPEMENT">Equipement</option>
                                <option value="CONSOMMABLE">Consommable</option>
                                <option value="GRAVITY-TOOL">GRAVITY-TOOL</option>
                              </select>
                            </div>

                            <div class="form-group">
                              <label class="text-danger" ng-show="errorDate_entree">{{ errorDate_entree }}</label><br>
                              <label>Date d'entrée:</label>
                              <input type="date" name="date_entree" ng-model="date_entree" class="form-control">
                            </div>
                            <div id="close"class="alert alert-success text-center" ng-show="insertSuccess">
                              <label class="text-success" >{{ insertSuccess }}</label>
                              <button class="close" ng-click="close()">&times;</button>
                            </div>
                            <input type="submit" name="insert" id="insert" ng-click="insertCategorie()" class="btn btn-primary mt-2" value="Enregistrer" >
                          </form>
                        </div>
                      </div>
                    </div>
                  </div>
                </li>
              </ul>
            </nav>
          </div>
    
        </header>
          
        </div>
        <div class="text-center bg-danger">
				<?php if(isset($_GET['warning'])){ 
					if($_GET['warning'] == 1){	
				?>
					<p class="">La quantité de sortie doit être inférieure ou éguale que la stock! </p>
				<?php }elseif($_GET['warning'] == 2){
					echo '<p class="">La quantité de sortie doit être supérieure que la stock! </p>';
				}elseif($_GET['warning'] == 3){
					echo '<p class="">La quantité de sortie ne peut être éguale à 0! </p>';
				}}?>
			</div>
      <div style="overflow: scroll; max-height:15cm; " >
        <table class="table" ng-init="displayTools()">
          <thead>
              <th>Designation</th>
              <th>Réf GBL</th>
              <th>Quantité</th>
              <th>Date d'entrée</th>
              <th>Nom d'utilisateur</th>
              <?php if($utilisateur =="admin"){?>
              <th>Action</th>
              <?php }?>
            </tr>
          </thead>
          <tbody class="text-center">
              <tr ng-repeat="tool in tools |filter :recherche">
                <td class="d-flex flex-column" id="accordion{{ tool.id_tool }}"><a href="" title="See More" data-toggle="collapse" data-target="#panneau{{ tool.id_tool}}" class="open">{{ tool.designation |uppercase }}</a> <br>
                <?php if($utilisateur =="admin"){?>  
                  <i>
                    <a ng-click="suppTool(tool.id_tool)" href="" class="float-right edit"> <small> Delete <ion-icon name="trash-outline"></ion-icon></small> </a>
                  </i>
                  <i>
                    <a href="" class="float-right edit"> <small> Edit <ion-icon name="create-outline"></ion-icon> </small> </a>
                  </i>
                  <?php }else{ echo "";}?>
                  <section class="collapse" id="panneau{{ tool.id_tool}}" data-parent="#accordion{{ tool.id_tool }}">
                    <!-------------------- display_images --------------------------->
                    <!-- <div class="">
                      <button class="btn btn-primary"><ion-icon name="image-outline" class="mt-3" style="font-size:30px;" ng-click="voirImage(tool.id_tool)"></ion-icon></button>
                      <div class="row display">
                          <div class="col-12-col-lg-12"  id="show{{ tool.id_tool }}">
                            
                          </div>
                      </div>
                    </div> -->
                    <!-------------------- display_images --------------------------->
                  <?php if($utilisateur =="admin"){?>
                    <div>
                      <a class="upload" href="upload_file?idTool={{ tool.id_tool }}&designation={{ tool.designation }}">
                        <p><ion-icon name="image-outline" class="mt-3"></ion-icon> See and Upload Picture</p>
                      </a>
                    </div>
                    <?php }else{?>
                      <div>
                        <a class="upload" href="upload_file?idTool={{ tool.id_tool }}&designation={{ tool.designation }}">
                          <p><ion-icon name="image-outline" class="mt-3"></ion-icon> See Photo</p>
                        </a>
                    </div>
                    <?php }?>
                    
                    <table class="table">
                      <thead>
                        <tr>
                          <th>ID</th>
                          <th>Tool Ref</th>
                          <th>Type</th>
                          <th>Category</th>
                          <th>Color</th>
                          <th>Marque</th>
                        </tr>
                        
                      </thead>
                      <tbody>
                        <tr>
                          <td>{{ tool.id_tool}}</td>
                          <td>{{ tool.ref}}</td>
                          <td>{{ tool.type_tool  }}</td>
                          <th>{{ tool.categorie }}</th>
                          <th>{{ tool.couleur }}</th>
                          <th>{{ tool.marque }}</th>
                        </tr>
                      </tbody>
                    </table>
                  </section>
                </td>
          
                <td>{{ tool.ref_gbl }}</td>
                <td>{{ tool.quantite }}</td>
                <td>{{ tool.date_entree | date  }}</td>

                <td>{{ tool.emetteur }}</td>
                <?php if($utilisateur == "admin"){?>
                <td>
                  <div id="formSortie">   
                  </div>  
                  
                    <button class="btn btn-primary btn-sortie{{ tool.id_tool }}"  ng-click="todoAdd(tool.id_tool,tool.designation,tool.quantite)">Add</ion-icon></button>
                  
                </td>
                <?php }elseif($utilisateur != "admin"){ echo "";}?>
              </tr>
          </tbody>
        </table>
        
      </div>
      <!-- Tools par catégorie   -->
      
    </div>
    <div class="col-12 col-lg-3">
      <?php if($utilisateur == "admin"){?>
      <div class="title text-center bg-dark-purple" style="padding: 2% 2%;">
        <h3 style="color:#0D0221;">Tools cart</h3>
      </div>
      <!-- <form ng-submit="todoAdd()">
        <input type="text" ng-model="todoInput" size="50" placeholder="Add New">
        <input type="submit" value="Add New">
      </form> -->

       
      <div class="row">
        <div class="col-12 col-lg-12">
          <p class="text-center" ng-show="listeVide">{{ listeVide }}</p>
          
          <form action="approuver" method="POST">
              <div class="row" ng-repeat="x in todoList" class="bg-success mt-2">
                <div class="col-12 col-sm-1">
                  <input type="checkbox" checked id="check" class="mt-2" ng-model="x.done" >
                </div>
                <div class="col-12 col-sm-4">
                  <input type="hidden"  name="idTool[]" id="inputId" value="{{x.todoId}}"><span class="mt-2" ng-bind="x.todoText"></span>
                </div>
                <div class="col-12 col-sm-2">
                  <input type="text" style="width:1cm;" class="mt-2" name="qte_sortie[]" value="{{ x.todoQte }}">
                </div>
                <div class="col-12 col-sm-3">
                  <p><button ng-click="remove(x.todoId)" class="btn btn-danger mt-2 action"><ion-icon name="trash-outline"></ion-icon></button> </p>
                </div>
              </div>
              
              <div class="action">
                <div class="form-group">    
                  <label for="">Date de sortie:</label>
                  <input type="date" ng-model="date_sortie" name="date_sortie" required="" class="form-control">
                </div>

                <div class="form-group">
                  <label for="">Lieu de départ:</label>
                  <input type="text" ng-model="lieu_depart" name="lieu_depart" required="" class="form-control">
                </div>

                <div class="form-group">
                  <label for="">Lieu de destination:</label>
                  <input type="text" ng-model="lieu_dest" name="lieu_dest" required="" class="form-control">
                </div>

                <div class="form-group">
                  <label for="">Travaux à faire:</label>
                  <input type="text" ng-model="travaux" name="travaux" required="" class="form-control">
                </div>

                <div class="form-group">
                  <label for="">Nom du responsable:</label>
                  <!-- <input type="text" ng-model="nom_resp" name="nom_resp" required="" class="form-control"> -->
                  <select name="nom_resp" ng-model="nom_resp" class="form-control" ng-model="nom_resp" id="">
                    <?php while($personnel = $personnels->fetch()){ ?>
                    <option value="<?php echo $personnel['nom_et_prenom'];?>"><?php echo $personnel['nom_et_prenom'];?></option>
                    <?php } ?>
                  </select>
                </div>

                <div class="form-group">
                  <label for="">Observation:</label>
                  <input type="text" ng-model="obs" name="obs" required="" class="form-control">
                </div>

                <button type="submit" class="btn btn-success mt-2">Approuver</button>
              </div>
          </form>
          
        </div>
        <!-- </div> -->
      </div>
        

      <!-- <ul id="myUL">
        
      </ul> -->
      <?php }else{?>
        <div class="title text-center bg-dark-purple" style="padding: 2% 2%;">
          <h3 style="color:#0D0221;">Last Recent</h3>
        </div>
        <div class="row">
          <div class="col-lg col-lg-12">
            <table class="table">
              <?php while($last = $last_recent->fetch()){?>
              <tr>
                
                  <td><?php echo $last['designation'];?></td>
                  <td><?php echo $last['marque'];?></td>
              
              </tr>
              <?php } ?>
            </table>
          </div>
        </div>
      <?php }?>
    </div>
  </div>
  
</div>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="https://ajax.googleapis.com/ajax/libs/angularjs/1.6.9/angular.min.js"></script>
<!-- <script src="https://ajax.googleapis.com/ajax/libs/angularjs/1.6.9/angular-route.js"></script> -->
<!-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script> -->
<script>

 var app = angular.module('app_liste_materiel', []);

  app.controller('materiel_controller',  function($scope,$http,$interval){
      $scope.displayTools = function(){
        $http.get("tools.html").success(function(data){
        $scope.tools = data;
        console.log(data);
       
        });
      }
      
      // $scope.voirImage = function(idTool)
      // {
      //  $('#show'+idTool).load('accueil');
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
                  'qte': $scope.qte,
                  'type_tool': $scope.type_tool,
                  'date_entree':$scope.date_entree
              }
       }).success(function(data){
       
        if(data.error){
          $scope.errorDesignation = data.error.errorDesignation;
          $scope.errorDate_entree = data.error.errorDate_entree;
          $scope.errorQte = data.error.errorQte;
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
          $scope.qte = null;
          $scope.type_tool = null;
          $scope.date_entree = null;
          $scope.displayTools();
        }
       }); 
      
       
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
      $('.action').hide();
     
      $scope.todoList = [{todoText:'', done:false}];
      if($scope.todoList = []){
        $('.action').hide();
        $scope.listeVide = "Empty!";
      }
      
      $scope.todoAdd = function(id,designation,quantite) {
        
        
        $scope.todoList.push({todoText:designation, todoId:id, todoQte:quantite, done:false});
        $scope.listeVide = "";
        $('.action').show(1000);
      $('.btn-sortie'+id).hide();
       
    };
    

    $scope.remove = function(id) {
        var oldList = $scope.todoList;
        $scope.todoList = [];
        angular.forEach(oldList, function(x) {
            if (!x.done)
             $scope.todoList.push(x);
             $('.btn-sortie'+id).show();
        });
        $('#btn-sortie'+id).show();
        // if($scope.todolist = [{todoText:'', done:false}]){
        //   $scope.listeVide = "Panier vide!";
        //   $('.action').hide();
        // }else{
        //   $('.action').show();
        // }
        
    };
    
    $scope.approuver = function(idTool,qte_sortie)
    {
      alert(id);
    }


  }); 
  //  function preview(){
  //   var totalFiles = $('#fileImg').get(0).files.lenght;
  //   for (var i = 0; i < totalFiles; i++) {
  //     $('#preview').append("<img src='"+URL.createObjectURL(event.target.files[i])+"'>");     
  //   }
  //  }
</script>
<style>
  
</style>
<!-- ####################################################################################################### -->
