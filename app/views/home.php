<?php

/** 
 * @var array $livreurs
 * @var array $motos
 */

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>

<body>
    <h2>Formulaire de tournee</h2>
    <form action="/save-tournee" method="post">
        <label for="livreurs">Livreurs :</label>
        <select name="livreurs" id="livreurs">
            <?php foreach ($livreurs as $livreur) : ?>
                <option value="<?= $livreur["id"] ?>"><?= $livreur["nom"] ?></option>
            <?php endforeach; ?>
        </select><br>
        <label for="motos">Motos : </label>
        <select name="motos" id="moto">
            <?php foreach ($motos as $moto) : ?>
                <option value="<?= $moto["id"] ?>"><?= $moto["numero"] ?></option>
            <?php endforeach; ?>
        </select><br>
        <label for="dateDebut">Date de debut :</label>
        <input type="dateDebut" name="dateDebut" id="dateDebut" placeholder="date de debut de tournee"><br>
        <label for="heureDebut">Heure :</label>
        <select name="heureDebut" id="heureDebut" required><br>
            <option value="">-- choisir --</option>
            <?php for ($h = 0; $h < 24; $h++): ?>
                <option value="<?= $h ?>"><?= sprintf('%02d h', $h) ?></option>
            <?php endfor; ?>
        </select><br>
        <label for="dateFin">Date de fin :</label>
        <input type="dateFin" name="dateFin" id="dateFin" placeholder="date de fin de tournee"><br>
        <select name="heureFin" id="heureFin" required>
            <option value="">-- choisir --</option>
            <?php for ($h = 0; $h < 24; $h++): ?>
                <option value="<?= $h ?>"><?= sprintf('%02d h', $h) ?></option>
            <?php endfor; ?>
        </select><br>
        <label for="montant">Montant: </label>
        <input type="text" name="montant" id="montant"><br>
        <label for="carburant">Carburant :</label>
        <input type="text" name="carburant" id="carburant"><br>
        <input type="submit" value="Valider">
    </form>
</body>

</html>