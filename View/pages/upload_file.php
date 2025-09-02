
<div class="container-fluid">
    <div class="text-center">
        <?php if($utilisateur == "admin"){?>
            <h3>Upload picture for <?php echo $designation; ?></h3>
        <?php }else{ ?>
            <h3>Picture for <?php echo $designation; ?></h3>
        <?php }?>
    </div>
    <div class="formdesign">
        <?php if($utilisateur == "admin"){?>
        <form action="process" method="POST" enctype="multipart/form-data">
            <p>Please Select Image</p><br> <br>
            <input type="hidden" name="idTool" value="<?php echo $idTool; ?>">
            <input type="file" name="image[]" multiple><br><br>
            <input type="submit" name="submit" value="Upload">
        <?php }else{ echo ""; }?>
        </form>
        <div class="row">
            <div class="col-12 col-lg-12" >
                <table class="table mt-2">
                    <tr>
                    <?php while($img = $images->fetch()){ ?>
                        <td><img src="images/uploads/<?php echo $img['nom_image'];?>" alt="" style="width:3cm; height:3.5cm; "></td>
                    <?php }?>
                    </tr>
               </table>
            </div> 
        </div>
    </div>
</div>
