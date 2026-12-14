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
    <form action="/save-tournee" method="post">
        <select name="livreurs" id="livreurs">
            <?php foreach ($livreurs as $livreur) : ?>
                <option value="<?= $livreur["id"] ?>"><?= $livreur["nom"] ?></option>
            <?php endforeach; ?>
        </select>
        <select name="motos" id="moto">
            <?php foreach ($motos as $moto) : ?>
                <option value="<?= $moto["id"] ?>"><?= $moto["numero"] ?></option>
            <?php endforeach; ?>
        </select>
        <input type="dateDebut" name="dateDebut" id="dateDebut" placeholder="date de debut de tournee"><br>
        <label for="heureDebut">Heure :</label>
        <select name="heureDebut" id="heureDebut" required>
            <option value="">-- choisir --</option>
            <?php for ($h = 0; $h < 24; $h++): ?>
                <option value="<?= $h ?>"><?= sprintf('%02d h', $h) ?></option>
            <?php endfor; ?>
        </select>
        <input type="dateFin" name="dateFin" id="dateFin" placeholder="date de fin de tournee"><br>
        <select name="heureFin" id="heureFin" required>
            <option value="">-- choisir --</option>
            <?php for ($h = 0; $h < 24; $h++): ?>
                <option value="<?= $h ?>"><?= sprintf('%02d h', $h) ?></option>
            <?php endfor; ?>
        </select>
        <input type="text" name="montant" id="montant"><br>
        <input type="text" name="carburant" id="carburant"><br>
        <input type="submit" value="Valider">
    </form>
</body>

</html>