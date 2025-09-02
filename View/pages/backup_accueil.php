<div class="container" ng-app="app_liste_materiel" ng-controller="materiel_controller">
  <div class="row">
    <div class="col-12 col-lg-12">
      <div style="border-bottom: 1px solid grey;">
        <header class="navbar navbar-expand-md navbar-light bg-dark-purple">
    
          <span class="navbar-text" style="color: #EAE0D5;">All Tools</span>
          <button class="navbar-toggler" data-toggle="collapse" data-target="#navbar-content">
            <span class="navbar-toggler-icon"></span>
          </button>
          <div class="collapse navbar-collapse" id="navbar-content">
            <form action="" method="POST" class="ml-2">
                <div class="input-group">
                  <input type="text" name="re" ng-model="recherche" placeholder="Rechercher..." class="form-control">
                  <div class="input-group_append">
                    <button class="btn btn-primary">Recherche</button>
                  </div>
                </div>
            </form>
            <nav class="ml-auto">
              <ul class="navbar-nav">
                <!-- <li class="nav-item mr-2">
                  <a class="nav-link btn bg-light" href="allTools" ><Strong>Tout les matériels</Strong></a>
                </li> -->
                <li class="nav-item">
                  <a href="" class="nav-link btn btn-primary" data-toggle="modal" data-target="#ajoutModal" style="color: #EAE0D5;"><strong>Ajouter</strong></a>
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
                                <option value="APPAREIL DE MESURE">APPAREIL DE MESURE</option>
                                <option value="TESTER">TESTER</option>
                                <option value="BIDON">BIDON</option>
                                <option value="BONBONNE">BONBONNE</option>
                                <option value="CITERNE">CITERNE</option>
                                <option value="CLE DYNAMOMETRIQUE">CLE DYNAMOMETRIQUE</option>
                              </select>
                              
                            </div>
                            <div class="form-group">
                              <input type="date" name="date_entree" ng-model="date_entree" class="form-control">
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
      <table class="table" ng-init="displayTools()">
        <thead>
            <th>Designation</th>
            <th>Réf GBL</th>
            <th>Date d'entrée</th>
            <th>Nom d'utilisateur</th>
            <th>Action</th>
            
          </tr>
        </thead>
        <tbody class="text-center">
            <tr ng-repeat="tool in tools |filter :recherche ">
              <td class=""><a href="Materiel_par_categorie.html?id={{ tool.id_tool }}" class="open">{{ tool.designation |uppercase }}</a> <br>
                <i>
                  <a ng-click="suppTool(tool.id_tool)" href="#" class="float-right edit"> <small> Supprimer </small> </a>
                </i>
                <i>
                  <a href="" class="float-right edit"> <small> Modifier |</small> </a>
                </i>
              </td>
              
              <td>{{ tool.ref_gbl }}</td>
              <td>{{ tool.date_entree | date  }}</td>
              
              <td>{{ tool.emetteur }}</td>
              <td>
                <div id="formSortie">
                  
                </div>
                <button class="btn btn-primary" data-toggle="modal" data-target="#sortieMat{{ tool.id_tool }}">Sortie</button>
                <div class="modal" id="sortieMat{{ tool.id_tool }}">
                  <div class="modal-dialog">
                    <div class="modal-content">
                      <div class="modal-header">
                        <h1 class="h5">Sortie pour {{ tool.designation }} {{ tool.ref_gbl }}</h1>
                        <button class="close" data-dismiss="modal">&times;</button>
                      </div>
                      <div class="modal-body">
                      <form name="sortieForm" ng-submit="sortieMat()">  
                        <label class="text-success" ng-show="successSortie">{{ successSortie }}</label>
                        <div class="form-group">
                          <label><strong>Date de sortie: <span class="text-danger">*</span></strong></label>
                          <input type="date" name="date_sortie" ng-model="sortie.dateSortie" class="form-control">
                          <span class="text-danger" ng-show="errorDateSortie">{{ errorDateSortie }}</span>
                        </div>

                        <div class="form-group">
                          <label><strong>Lieu de départ: <span class="text-danger">*</span></strong></label>
                          <input type="text" name="lieu_depart" ng-model="sortie.lieuDepart" class="form-control" placeholder="Lieu de départ...">
                          <span class="text-danger" ng-show="errorLieuDepart">{{ errorLieuDepart }}</span>
                        </div>

                        <div class="form-group">
                          <label><strong>Lieu de déstination: <span class="text-danger">*</span></strong></label>
                          <input type="text" name="lieu_dest" ng-model="sorite.lieuDest" class="form-control" placeholder="Lieu de déstination...">
                          <span class="text-danger" ng-show="errorLieuDest">{{ errorLieuDest }}</span>
                        </div>

                        <div class="form-group">
                          <label><strong>Travaux à faire:<span class="text-danger">*</span></strong></label>
                          <input type="text" name="travaux" ng-model="sortie.travaux" class="form-control" placeholder="travaux à faire...">
                          <span class="text-danger" ng-show="errorTravaux">{{ errorTravaux }}</span>
                        </div>

                        <div class="form-group">
                          <label><strong>Nom complet du résponsable:<span class="text-danger">*</span></strong></label>
                          <input type="text" name="nom_resp" class="form-control" ng-model="sortie.nomResp" placeholder="Nom du résponsable...">
                          <span class="text-danger" ng-show="errorNomResp">{{ errorNomResp }}</span>
                        </div>

                        <div class="form-group">
                          <label><strong>Observation :<span class="text-danger">*</span></strong></label>
                          <input type="text" name="obs" class="form-control" ng-model="sortie.obs" placeholder="Observation...">
                          <span class="text-danger" ng-show="errorObs">{{ errorObs }}</span>
                        </div>

                        <div class="form-group">
                          <label><strong>Matériel: <span class="text-danger">{{ tool.designation }}</span></strong></label>

                        </div>

                        <input class="btn btn-primary float-left" type="submit" name="sortie" value="Approuver">
                      </form>
                      </div>
                    </div>
                  </div>
                </div>
              </td>
            </tr>
        </tbody>
      </table>
      <!-- Tools par catégorie   -->
      
    </div>
  </div>
</div>
<script type="text/javascript" src="<?php echo ASSETS.'myApp.js'?>"></script>

<!-- ####################################################################################################### -->
