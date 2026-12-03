// Test de charge k6 : décisions de paiement d'OPA (quatre yeux, plafonds).
//   k6 run scripts/testdata/k6-opa.js        (OPA démarré : ./stack.sh up fabric)
// Les seuils font échouer la commande (code de sortie ≠ 0) si le service dégrade.
import http from 'k6/http';
import { check } from 'k6';

export const options = {
  vus: 5,
  duration: '3s',
  thresholds: {
    http_req_failed: ['rate<0.01'],
    http_req_duration: ['p(95)<250'],
    checks: ['rate==1'],
  },
};

const url = `http://127.0.0.1:${__ENV.OPA_PORT || 18181}/v1/data/avangard/payments/allow`;
const body = JSON.stringify({
  input: {
    operation_id: 'op-charge',
    maker: 'alice',
    checker: 'bob',
    checker_roles: ['checker'],
    amount: 1000,
    currency: 'EUR',
  },
});

export default function () {
  const r = http.post(url, body, { headers: { 'Content-Type': 'application/json' } });
  check(r, { 'décision positive': (x) => x.json('result') === true });
}
