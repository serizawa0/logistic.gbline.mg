<?php 
	// session_start();
	
	include('layout/header.php');
	// echo '<div class="container" ng-app="app_liste_materiel" ng-controller="materiel_controller" >';
	
	// echo '</div>';
	
	
	
?>
<div class="myContainer">
 		<div class="navigation">
 			<ul>
 				<li>
 					<a href="#">
 						<span class="mt-3 ml-2"><img src="images/logo.png" alt="logo" style="width:1cm;"></span>
 						<span class="title"><strong><?php echo $p; ?></strong></span>
 					</a>
 				</li>

 				 <li>
 					<a href="accueil">
 						<span class="icon"><ion-icon name="home-outline"></ion-icon></span>
 						<span class="title">HOME</span>
 					</a>
 				</li>

 				<li>
 					<a href="sortie.html">
 						<span class="icon"><ion-icon name="arrow-forward-outline"></ion-icon></span>
 						<span class="title">Sortie</span>
 					</a>
 				</li>

 				<li>
 					<a href="retour.html">
 						<span class="icon"><ion-icon name="arrow-back-outline"></ion-icon></span>
 						<span class="title">Retour</span>
 					</a>
 				</li>

				<li>
 					<a href="historique_page.html">
 						<span class="icon"><ion-icon name="newspaper-outline"></ion-icon></span>
 						<span class="title">Historic</span>
 					</a>
 				</li>
				 <li>
					<a href="deconnexion">
						<span class="icon"><ion-icon name="log-out-outline"></ion-icon></span>
						<span class="title">LogOut</span>
					</a>
				</li>

 			</ul>
 		</div>
 	
 		<!-- =================== Main ==================================================== -->
 		<div class="main">
 			<div class="topbar">
 				<div class="toggle">
 					<ion-icon name="menu-outline"></ion-icon>
 				</div>
 		
				
 				<div class="search">
				 	
 					<label>
 						<!-- <input type="text" name="re" ng-model="recherche" placeholder="Search... " name="">
 						<ion-icon name="search-outline">search</ion-icon> -->
						  LOGISTIC GLOBAL BUSINESS LINE
 					</label>
 				</div>
				 
 				<div class="user">
 					<!-- <img src="assets/img/user.png" alt="user"> -->
					  <ion-icon name="person-circle-outline"></ion-icon>
 				</div>
 			</div>
			<?php echo $contenu;?>
 			<!-- =================== Card ==================================================== -->
 			<!-- <div class="cardBox">
 				<div class="card">
 					<div>
 						<div class="numbers">1,504</div>
 						<div class="cardName">Daily Views</div>
 					</div>

 					<div class="iconBx">
 						xxx
 					</div>
 				</div>

 				<div class="card">
 					<div>
 						<div class="numbers">1,504</div>
 						<div class="cardName">Daily Views</div>
 					</div>

 					<div class="iconBx">
 						xxx
 					</div>
 				</div>

 				<div class="card">
 					<div>
 						<div class="numbers">1,504</div>
 						<div class="cardName">Daily Views</div>
 					</div>

 					<div class="iconBx">
 						xxx
 					</div>
 				</div>

 				<div class="card">
 					<div>
 						<div class="numbers">1,504</div>
 						<div class="cardName">Daily Views</div>
 					</div>

 					<div class="iconBx">
 						xxx
 					</div>
 				</div>
 			</div> -->
 			<!-- =================== order details list ============================================= -->
 			<!-- <div class="details">
 				<div class="recentOrders">
 					<div class="cardHeader">
 						<h2>Recent Orders</h2>
 						<a class="btn" href="#">View All</a>
 					</div>

 					<table>
 						<thead>
 							<tr>
 								<td>Réf Matériel</td>
 								<td>Désignation</td>
 								<td>Réf GBL</td>
 								<td>Quantité</td>
 								<td>Date d'entrée</td>
 							</tr>
 						</thead>
 						<tbody>
 							<tr>
 								<td>5R123</td>
 								<td>Groupe éléctrogène</td>
 								<td>OTL/GBL/BR/GRE/001</td>
 								<td>1</td>
 								<td>15/05/2024</td>
 							</tr>
 							<tr>
 								<td>5R123</td>
 								<td>Groupe éléctrogène</td>
 								<td>OTL/GBL/BR/GRE/002</td>
 								<td>1</td>
 								<td>15/05/2024</td>
 							</tr>
 						</tbody>
 					</table>
 				</div> -->
 			<!-- =================== cart for materials ============================================= -->
 				<!-- <div class="recentCustumers">
 					<div class="cardHeader">
 						<h2>Cart for Tools</h2>
 					</div>
 					<table>
 						<tr>
 							<td width="60px">
 								<div class="imgBx"><img src="assets/img/user.png" alt="tools"></div>

 							</td>
 							<td><h4>Torque <br> <span>1500N.m</span></h4></td>
 						</tr>
 						<tr>
 							<td width="60px">
 								<div class="imgBx"><img src="assets/img/user.png" alt="tools"></div>

 							</td>
 							<td><h4>Clé Mixte <br> <span>36mm</span></h4></td>
 						</tr>
 						<tr>
 							<td width="60px">
 								<div class="imgBx"><img src="assets/img/user.png" alt="tools"></div>

 							</td>
 							<td><h4>Perceuse Chargeable<br> <span>PRC001</span></h4></td>
 						</tr>
 						<tr>
 							<td width="60px">
 								<div class="imgBx"><img src="assets/img/user.png" alt="tools"></div>

 							</td>
 							<td><h4>Clé Plate <br> <span>24mm</span></h4></td>
 						</tr>
 					</table>
 				</div> -->
 			</div>
 		</div>
 	</div>
 <script type="text/javascript" src="assets/js/main.js"></script>
<script src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.esm.js"></script>
<script src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.js"></script>
<?php include('layout/footer.php');?>