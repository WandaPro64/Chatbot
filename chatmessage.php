<?php
    $conn = mysqli_connect("localhost", "root", "", "chatbot") or die("Database connect error");
    $getMsg = mysqli_real_escape_string($conn, $_POST['text']);
    
    $checkData = "SELECT replies FROM bot WHERE queries LIKE '%$getMsg%'";
    $runQuery = mysqli_query($conn, $checkData) or die("An error has occured");

    if(mysqli_num_rows($runQuery) > 0){
        $fetch_data = mysqli_fetch_assoc($runQuery);
        $reply = $fetch_data['replies'];
        echo $reply;
        
    } else {
        echo "Sorry, I am unable to understand you.";
    }
?>