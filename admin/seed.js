const {
  initializeApp,
  applicationDefault
} = require('firebase-admin/app');

const {
  getFirestore
} = require('firebase-admin/firestore');

const fs = require('node:fs');
const path = require('node:path');

initializeApp({
  credential: applicationDefault(),
  projectId: 'merit-calculation-uitm',
});

const db = getFirestore();

async function seedRequirements() {
  const filePath = path.join(__dirname, 'requirements.json');

  const data = JSON.parse(
    fs.readFileSync(filePath, 'utf8')
  );

  const general = Object.entries(data.general_requirements);
  const programmes = Object.entries(data.programme_requirements);

  if (general.length !== 8 || programmes.length !== 30) {
    throw new Error('Unexpected number of requirements.');
  }

  const batch = db.batch();

  for (const [id, requirement] of general) {
    const ref = db.collection('general_requirements').doc(id);
    batch.create(ref, requirement);
  }

  for (const [id, requirement] of programmes) {
    const ref = db.collection('programme_requirements').doc(id);
    batch.create(ref, requirement);
  }

  await batch.commit();

  console.log('Firestore seeding completed successfully.');
  console.log(`General requirements: ${general.length}`);
  console.log(`Programme requirements: ${programmes.length}`);
}

seedRequirements().catch((error) => {
  console.error('Seeding failed:', error.message);
  process.exitCode = 1;
});