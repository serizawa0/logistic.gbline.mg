<div class="container-fluid" ng-app="app_sortie" ng-controller="sortie_controller">
	<div class="row">
		<div class="col-12 col-lg-12">
			<header class="navbar navbar-expand-md navbar-light bg-dark-purple mt-3">
				<span class="navbar-text" style="color: #0D0221;">Historical</span>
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
			<div style="overflow: scroll; max-height:15cm; ">
				<table class="table" ng-init="displayOut()">
					<tr>
						<th>Réference GBL</th>
						<th>Designation</th>
						<th>Quantité Sortie</th>
						<th>Recepteur</th>
						<th>Destination</th>
						<th>Date de sortie</th>
						<th>Remarque Sortie</th>
						<th>Quantité retour</th>
						<th>Retourneur</th>
						<th>Destination</th>
						<th>Date de retour</th>
						<th>Remarque retour</th>
						
						
					</tr>
				
					<tr ng-repeat="sortie in display | filter:recherche">
						<td>{{ sortie.Ref_gbl }}</td>
						<td>{{ sortie.designation }}</td>
						<td>{{ sortie.quantite_sortie }}</td>
						<td>{{ sortie.nom_responsable }}</td>
						<td>{{ sortie.destination }}</td>
						<td>{{ sortie.date_sortie }}</td>
						<td>{{ sortie.obs_sortie }}</td>
						<td>{{ sortie.qte_retour }}</td>	
						<td>{{ sortie.nom_resp_r }}</td>	
						<td>{{ sortie.destination_r }}</td>	
						<td>{{ sortie.date_retour }}</td>	
						<td>{{ sortie.obs_retour }}</td>
										
					</tr>
				
				</table>
			</div>
		</div>
		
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
				url:"historique.html",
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
	  
	


  }); 
  
</script>