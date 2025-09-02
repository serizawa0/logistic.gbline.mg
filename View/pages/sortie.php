<div class="container-fluid" ng-app="app_sortie" ng-controller="sortie_controller">
	<div class="row">
		<?php if($utilisateur == 'admin')
			{
				$col = 'col-lg-9';
			}else{
				$col = 'col-lg-12';
			}
		?>
		<div class="col-12 <?php echo $col; ?>">
			<header class="navbar navbar-expand-md navbar-light bg-dark-purple mt-3">
				<span class="navbar-text" style="color:#0D0221;">Exported Tools</span>
				<button class="navbar-toggler" data-toggle="collapse" data-target="#navbar-content">
				  <span class="navbar-toggler-icon"></span>
				</button>
				<div class="collapse navbar-collapse" id="navbar-content">
				  <form class="ml-2">
				  	<div class="search">
 				        <label>
 				        <input type="text" name="re" ng-model="recherche" placeholder="Search... " name="">
 				        <ion-icon name="search-outline"></ion-icon>
 				        </label>
 				    </div>
				  </form>
				</div>
			</header>
			<div class="text-center bg-danger">
				<?php if(isset($_GET['warning'])){ 
					if($_GET['warning'] == 1){	
				?>
					<p class="">La quantité de sortie doit être inférieur ou éguale que la stock! </p>
				<?php }elseif($_GET['warning'] == 2){
					echo '<p class="">La quantité de sortie doit être supérieure que la stock! </p>';
				}elseif($_GET['warning'] == 3){
					echo '<p class="">La quantité de sortie ne peut être éguale à 0! </p>';
				}}?>
			</div>
			<div style="overflow: scroll; max-height:15cm; ">
				<table class="table" ng-init="displayOut()">
					<tr>
						<th>Réference GBL</th>
						<th>Designation</th>
						<th>Quantité sortie</th>
						<th>Nom du responsable</th>
						<th>Destination</th>
						<th>Travaux à faire</th>
						<th>Date de sortie</th>
						<th>Sortie par</th>
						<?php if($utilisateur == "admin"){?>
						<th>Action</th>
						<?php }else{ echo "";}?>
					</tr>
				
					<tr ng-repeat="sortie in display | filter:recherche">
						<td>{{ sortie.Ref_gbl }}</td>
						<td>{{ sortie.designation }}</td>
						<td>{{ sortie.quantite_sortie }}</td>
						<td>{{ sortie.nom_responsable }}</td>
						<td>{{ sortie.destination }}</td>
						<td>{{ sortie.travaux_a_faire }}</td>
						<td>{{ sortie.date_sortie }}</td>
						<td>{{ sortie.pseudo }}</td>
						<?php if($utilisateur == "admin"){?>
						<td>
							<button class="btn btn-primary btn-retour{{ sortie.id_sortie }}"  ng-click="todoAdd(sortie.id_sortie,sortie.designation,sortie.quantite_sortie,sortie.id_tool)">Retour</button>
						</td>	
						<?php }elseif($utilisateur != "admin"){ echo ""; }?>				
					</tr>
				
				</table>
			</div>
		</div>
		<?php if($utilisateur == "admin"){?>
		<div class="col-12 col-lg-3 mt-3">
      		<div class="title text-center bg-dark-purple" style="padding: 2% 2%;">
      		  <h3 style="color:#0D0221;">Tools Cart</h3>
      		</div>
      		<div class="row">
      		  	<div class="col-12 col-lg-12" style="overflow: scroll; max-height:15cm; ">
      		    	<p class="text-center" ng-show="listeVide">{{ listeVide }}</p>
					  <p>{{errortext}}</p>

          			<form action="envoyer" method="POST">
            		  <div class="row" ng-repeat="x in todoList" class="bg-success mt-2">
            		    <div class="col-12 col-sm-1">
            		      <input type="checkbox" checked id="check" class="mt-2" ng-model="x.done" >
            		    </div>
            		    <div class="col-12 col-sm-4">
							<input type="hidden"  name="idTool[]" id="inputIdTool" value="{{x.todoIdTool}}">
            		      <input type="hidden"  name="idSortie[]" id="inputId" value="{{x.todoIdS}}"><span class="mt-2" ng-bind="x.todoText"></span>
            		    </div>
            		    <div class="col-12 col-sm-2">
            		      <input type="text" style="width:1cm;" class="mt-2" name="qte_retour[]" required="" value="{{ x.todoQte }}" >
            		    </div>
            		    <div class="col-12 col-sm-3">
            		      <p><button ng-click="remove(x.todoIdS)" class="btn btn-danger mt-2 action">Supprimer</button> </p>
            		    </div>
            		  </div>

            		  <div class="action">
            		    <div class="form-group">    
            		      <label for="">Date de retour:</label>
            		      <input type="date" ng-model="date_retour" required="" name="date_retour" class="form-control">
            		    </div>

                		<div class="form-group">
                		  <label for="">Lieu de destination:</label>
                		  <input type="text" ng-model="lieu_dest" required="" name="lieu_dest" class="form-control">
                		</div>

                		<div class="form-group">
                		  <label for="">Nom du responsable:</label>
                		  <!-- <input type="text" ng-model="nom_resp" required="" name="nom_resp" class="form-control"> -->
						  <select name="nom_resp" class="form-control" ng-model="nom_resp" id="">
                    		<?php while($personnel = $personnels->fetch()){ ?>
                    		<option value="<?php echo $personnel['nom_et_prenom'];?>"><?php echo $personnel['nom_et_prenom'];?></option>
                    		<?php } ?>
                  			</select>
                		</div>

                		<div class="form-group">
                		  <label for="">Observation:</label>
                		  <input type="text" ng-model="obs" required="" name="obs" class="form-control">
                		</div>

                		<button type="submit" class="btn btn-success mt-2" >Envoyer</button>
              			</div>
          			</form>
        		</div>
        
    		</div>
		</div>
		<?php }else{ echo '';}?>
	</div>
</div>
<!-- <script type="text/javascript" src="../../layout/angular.js"></script> -->
<!-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="https://ajax.googleapis.com/ajax/libs/angularjs/1.6.9/angular.min.js"></script>
<script src="https://ajax.googleapis.com/ajax/libs/angularjs/1.6.9/angular-route.js"></script> -->
<script>

 var app = angular.module('app_sortie', []);

  app.controller('sortie_controller',  function($scope,$http,$interval){
      $scope.displayOut = function(){
		$http(
			{
				method: "GET",
				url:"sortieMat.html",
			}
		).success(function(response){
			$scope.display = response;
			
        	console.log(response);
		});
        // $http.get("sortieMat.html").success(function(response){
        
       
        // });
      }
     

     
      $interval(function(){
        // $scope.displayTools();
      },5000);
	  $('.action').hide();
     
      $scope.todoList = [{todoText:'', done:false}];
      if($scope.todoList = []){
        $('.action').hide();
        $scope.listeVide = "Empty!";
      }
      
      $scope.todoAdd = function(id,designation,quantite,idTool) {
      
		$scope.errortext = "";
		
			$scope.todoList.push({todoText:designation, todoIdS:id, todoQte:quantite,todoIdTool:idTool, done:false});
        	$scope.listeVide = "";
			$('.action').show(1000);
      		$('.btn-retour'+id).hide();
    
       
    };
	$scope.remove = function(idTool) {
		// $scope.todoList.splice(x, id);
        var oldList = $scope.todoList;
        $scope.todoList = [];
        angular.forEach(oldList, function(x) {
            if (!x.done)
             $scope.todoList.push(x);
             $('.btn-retour'+idTool).show();
        });
            //  $('.btn-sortie'+id).show();
        // });
        // // $('#btn-sortie'+id).show();
       
    };


  }); 
  
</script>