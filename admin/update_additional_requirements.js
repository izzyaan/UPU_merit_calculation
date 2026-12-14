const {
  initializeApp,
  applicationDefault,
} = require('firebase-admin/app');

const {
  getFirestore,
} = require('firebase-admin/firestore');

initializeApp({
  credential: applicationDefault(),
  projectId: 'merit-calculation-uitm',
});

const db = getFirestore();

const additionalRequirements = {
  PI020: [
    'Pass the interview conducted by the faculty.',
    'Pass the written test conducted by the faculty.',
  ],

  HS110: [
    'Meet the health requirements specified by the Malaysian Nursing Board.',
    'Be able to perform clinical work.',
    'Obtain medical fitness certification from a registered medical officer as specified by UiTM.',
  ],

  PH260: [
    'Pass the interview conducted by the Faculty of Pharmacy.',
  ],
};

async function updateRequirements() {
  const batch = db.batch();

  for (const [code, requirements] of Object.entries(
    additionalRequirements
  )) {
    const ref = db.collection('programmes').doc(code);
    const snapshot = await ref.get();

    if (!snapshot.exists) {
      throw new Error(`Programme not found: ${code}`);
    }

    batch.update(ref, {
      additionalRequirements: requirements,
    });

    console.log(`Prepared: ${code}`);
  }

  await batch.commit();
  console.log('Additional requirements updated successfully.');
}

updateRequirements().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});