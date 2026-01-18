let pc, localStream;
const servers = { iceServers:[{urls:'stun:stun.l.google.com:19302'}] };
async function startCall(){
    localStream = await navigator.mediaDevices.getUserMedia({audio:true});
    document.getElementById('my-audio').srcObject = localStream;

    pc = new RTCPeerConnection(servers);
    localStream.getTracks().forEach(t=>pc.addTrack(t,localStream));
    pc.ontrack = e=> document.getElementById('friend-audio').srcObject = e.streams[0];

    const offer = await pc.createOffer();
    await pc.setLocalDescription(offer);

    // TODO: AJAX send offer to friend (LAN)
}
document.getElementById('call-btn').onclick = startCall;
