<?php
session_start();
include 'db.php';

if(isset($_POST['register'])){
    $username = $_POST['username'];
    $email = $_POST['email'];
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT);

    $profile_image = 'default.png';
    if(isset($_FILES['profile_image']) && $_FILES['profile_image']['name'] != ''){
        $profile_image = time().'_'.$_FILES['profile_image']['name'];
        move_uploaded_file($_FILES['profile_image']['tmp_name'], 'upload/'.$profile_image);
    }

    $sql = "INSERT INTO users (username,email,password,profile_image) VALUES ('$username','$email','$password','$profile_image')";
    if(mysqli_query($conn,$sql)){
        $_SESSION['user_id'] = mysqli_insert_id($conn);
        $_SESSION['username'] = $username;
        header("Location: chat.php");
        exit;
    }else{
        $error = "Error: ".mysqli_error($conn);
    }
}
?>
<form method="post" enctype="multipart/form-data">
<input type="text" name="username" placeholder="Username" required>
<input type="email" name="email" placeholder="Email" required>
<input type="password" name="password" placeholder="Password" required>
<input type="file" name="profile_image">
<button type="submit" name="register">Register</button>
</form>
