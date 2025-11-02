const modal = document.getElementById('updateModal');
const closeBtn = document.querySelector('.close');
const updateForm = document.getElementById('updateForm');

function updateBinLevel(binId) {
    document.getElementById('binId').value = binId;
    document.getElementById('newLevel').value = '';
    modal.style.display = 'block';
}

closeBtn.onclick = function() {
    modal.style.display = 'none';
}

window.onclick = function(event) {
    if (event.target == modal) {
        modal.style.display = 'none';
    }
}

updateForm.onsubmit = function(e) {
    e.preventDefault();
    
    const binId = document.getElementById('binId').value;
    const newLevel = document.getElementById('newLevel').value;
    
    fetch('waste?action=updateLevel', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `action=updateLevel&binId=${binId}&newLevel=${newLevel}`
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            alert('Bin level updated successfully!');
            modal.style.display = 'none';
            location.reload();
        } else {
            alert('Error updating bin level. Please try again.');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Error updating bin level. Please try again.');
    });
};

setInterval(() => {
    if (!modal.style.display || modal.style.display === 'none') {
        location.reload();
    }
}, 30000);
