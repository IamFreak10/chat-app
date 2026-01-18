<?php
session_start();
include 'db.php';

$sender = $_SESSION['user_id'] ?? null;
$receiver = $_POST['receiver_id'] ?? null;
$message = $_POST['message'] ?? '';
$image = null;

if(!$sender || !$receiver){
    die('Sender or Receiver missing');
}

if(isset($_FILES['image']) && $_FILES['image']['name']!=''){
    $image = time().'_'.$_FILES['image']['name'];
    move_uploaded_file($_FILES['image']['tmp_name'],'upload/'.$image);
}

$sql = "INSERT INTO messages (sender_id,receiver_id,message,image) VALUES ('$sender','$receiver','$message','$image')";
if(mysqli_query($conn,$sql)){
    echo 'success';
}else{
    echo 'Error: '.mysqli_error($conn);
}
?>
