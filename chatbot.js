$(document).ready(function(){
    function sendMessage() {
        const $value = $("#data").val().trim();
        if ($value === "") return; // Prevent empty messages

        const $msg = '<div class="user-in in"><div class="msgheader"><p>' + $value + '</p></div></div>';
        $(".form").append($msg);
        $("#data").val('');

        // Show "thinking" animation
        const $thinking = '<div class="bot-in in thinking"><div class="msgheader"><p><span class="dots">...</span></p></div></div>';
        $(".form").append($thinking);
        $(".form").scrollTop($(".form")[0].scrollHeight);

        // Simulate 3-second delay
        setTimeout(() => {
            $(".thinking").remove(); // Remove thinking animation

            // Simulate bot reply
            $.ajax({
                url: 'chatmessage.php',
                type: 'POST',
                data: 'text='+$value,
                success: function(result){
                    const $reply = '<div class="bot-in in"><div class="msgheader"><p>'+ result +'</p></div></div>';
                    $(".form").append($reply);
                    $(".form").scrollTop($(".form")[0].scrollHeight);
                }
            });
        }, 500);
    }

    // Click event for the Send button
    $("#btn").on("click", sendMessage);

    // Keydown event for the Enter key
    $("#data").on("keydown", function(event) {
        if (event.key === "Enter") {
            event.preventDefault(); // Prevent default behavior (e.g., form submission)
            sendMessage();
        }
    });
});