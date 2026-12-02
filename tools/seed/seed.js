// Carga datos de prueba en Firestore con firebase-admin.
// Uso: GOOGLE_APPLICATION_CREDENTIALS=/ruta/fuera/del/repo/serviceAccount.json node tools/seed/seed.js
// (npm i firebase-admin en una carpeta temporal; la cuenta de servicio NUNCA va al repo)
const admin = require('firebase-admin');
const datos = require('./senaleticas.json');
admin.initializeApp({ credential: admin.credential.applicationDefault() });
const db = admin.firestore();
(async () => {
  const batch = db.batch();
  for (const s of datos) {
    batch.set(db.collection('senaleticas').doc(s.id), {
      ...s,
      fechaInstalacion: admin.firestore.Timestamp.fromDate(new Date(s.fechaInstalacion)),
    });
  }
  batch.set(db.collection('contadores').doc('senaleticas'), { ultimo: datos.length });
  await batch.commit();
  console.log(`OK: ${datos.length} señaléticas cargadas`);
})();
