async function processPayment() {
    const amount = document.getElementById('amount').value;
    const phone = document.getElementById('phone').value;
    const operator = document.getElementById('form-title').innerText.replace('Transfert ', '');

    if (!amount || !phone) {
        alert("Veuillez remplir tous les champs");
        return;
    }

    const btn = document.querySelector('.btn-pay');
    btn.innerText = "Traitement...";
    btn.disabled = true;

    // Création des données à envoyer
    const formData = new FormData();
    formData.append('operateur', operator);
    formData.append('numero', phone);
    formData.append('montant', amount);

    try {
        const response = await fetch('api.php', { method: 'POST', body: formData });
        const data = await response.json();

        if (data.status === "success") {
            alert(`✅ Succès ! ${amount} FCFA envoyés.`);
            document.getElementById('user-balance').innerText = data.new_balance + " FCFA";
            toggleForm(); // Ferme le formulaire
        } else {
            alert("❌ Erreur : " + data.message);
        }
    } catch (error) {
        alert("Erreur de connexion au serveur");
    } finally {
        btn.innerText = "Confirmer le paiement";
        btn.disabled = false;
    }
}