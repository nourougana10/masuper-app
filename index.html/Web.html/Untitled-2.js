// Fonction pour ouvrir le formulaire de transfert
function ouvrirTransfert(operateur) {
    const numero = prompt("Entrez le numéro de téléphone " + operateur + " :");
    const montant = prompt("Entrez le montant à envoyer :");

    if (numero && montant) {
        confirmertransaction(operateur, numero, montant);
    }
}

// Fonction pour simuler la transaction
function confirmertransaction(op, num, mnt) {
    console.log(`Tentative de transfert ${op}...`);
    
    // Simulation d'une attente réseau
    setTimeout(() => {
        alert(`Succès ! ${mnt} FCFA envoyés au ${num} via ${op}.`);
        
        // Ajouter à l'historique dans la base de données (via API)
        enregistrerTransaction(op, num, mnt);
    }, 1500);
}

// Fonction pour les forfaits internet
function acheterForfait() {
    let choix = prompt("Choisir un pass :\n1. 500 Mo (200F)\n2. 1 Go (500F)\n3. 5 Go (2000F)");
    if(choix == "2") {
        alert("Pass 1 Go activé avec succès !");
    }
}