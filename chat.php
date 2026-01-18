<?php
session_start();
if(!isset($_SESSION['user_id'])) header("Location: index.php");
include 'db.php';
$me = $_SESSION['user_id'];
?>
<h2>Welcome, <?= $_SESSION['username'] ?></h2>
<a href="logout.php">Logout</a>

<div id="users-list">
<?php
$sql = "SELECT * FROM users WHERE id!='$me'";
$res = mysqli_query($conn,$sql);
while($row = mysqli_fetch_assoc($res)){
    echo "<div class='user' data-id='".$row['id']."'>";
    echo "<img src='upload/".$row['profile_image']."' width='40'>";
    echo $row['username']."</div>";
}
?>
</div>

<div id="chat-box"></div>
<input type="file" id="img-input">
<input type="text" id="msg-input" placeholder="Type message...">
<button id="send-btn">Send</button>
<button id="call-btn">Voice Call</button>
<audio id="my-audio" autoplay muted></audio>
<audio id="friend-audio" autoplay></audio>

<script src="assets/js/chat.js"></script>
<script src="assets/js/call.js"></script>
