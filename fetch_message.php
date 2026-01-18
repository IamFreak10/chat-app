<?php
session_start();
include 'db.php';
$me = $_SESSION['user_id'];
$friend = $_GET['friend_id'];

$sql = "SELECT m.*, u.username, u.profile_image FROM messages m
        JOIN users u ON u.id=m.sender_id
        WHERE (sender_id='$me' AND receiver_id='$friend') OR (sender_id='$friend' AND receiver_id='$me')
        ORDER BY created_at ASC";
$res = mysqli_query($conn,$sql);

while($row = mysqli_fetch_assoc($res)){
    echo "<div class='msg'>";
    echo "<img src='upload/".$row['profile_image']."' class='user-img'>";
    if($row['message']!='') echo "<p>".$row['message']."</p>";
    if($row['image']!='') echo "<img src='upload/".$row['image']."' class='chat-img'>";
    echo "</div>";
}
?>
