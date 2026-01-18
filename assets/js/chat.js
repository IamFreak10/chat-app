let selectedUserId = null;
document.querySelectorAll('.user').forEach(u=>{
  u.onclick = ()=> { selectedUserId = u.dataset.id; fetchMessages(); }
});

function fetchMessages(){
  if(!selectedUserId) return;
  fetch('fetch_message.php?friend_id='+selectedUserId)
  .then(res=>res.text())
  .then(data=> document.getElementById('chat-box').innerHTML=data);
}

setInterval(fetchMessages, 2000);

document.getElementById('send-btn').onclick = ()=>{
  if(!selectedUserId) { alert('Select a user!'); return; }

  const msg = document.getElementById('msg-input').value;
  const imgFile = document.getElementById('img-input').files[0];

  const fd = new FormData();
  fd.append('receiver_id', selectedUserId);
  fd.append('message', msg);
  if(imgFile) fd.append('image', imgFile);

  fetch('send_message.php',{
      method:'POST',
      body: fd
  })
  .then(res=>res.text())
  .then(data=>{
      console.log('Send response:', data); // <-- Debug
      document.getElementById('msg-input').value = '';
      document.getElementById('img-input').value = '';
      fetchMessages();
  });
};

