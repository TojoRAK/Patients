import json
import http.client
from pathlib import Path

import qrcode

from rabbit_mq import RabbitMQ

BACKEND = "localhost:8080"
CDN_PATH = Path("/usr/local/cdn/patients")
CDN_LINK = "http://localhost:77"
PATIENTS_ENDPOINT = "/Sante/api/patients"




def get_patients():
    conn = http.client.HTTPConnection(BACKEND, timeout=10)
    try:
        conn.request("GET", PATIENTS_ENDPOINT)
        response = conn.getresponse()
        body = response.read().decode("utf-8")

        if response.status < 200 or response.status >= 300:
            raise RuntimeError(
                f"L'API a renvoyé HTTP {response.status} {response.reason}: {body}"
            )

        try:
            patients = json.loads(body)
        except json.JSONDecodeError as error:
            raise RuntimeError("La réponse de l'API n'est pas un JSON valide") from error

        if not isinstance(patients, list):
            raise RuntimeError("La réponse de l'API doit contenir une liste de patients")

        return patients
    except (OSError, http.client.HTTPException) as error:
        raise RuntimeError(f"Impossible de contacter l'API des patients : {error}") from error
    finally:
        conn.close()

def traitement(message):
    CDN_PATH.mkdir(parents=True, exist_ok=True)
    patient_id = message
    qr_directory = CDN_PATH / str(patient_id) / "qrcode"
    qr_directory.mkdir(parents=True, exist_ok=True)

    file_path = qr_directory / f"{patient_id}-qrcode.jpeg"
    if not file_path.is_file():
        image = qrcode.make(f"{CDN_LINK}/patients/{patient_id}")
        image.save(file_path)
        print(f"Image enregistrée ici : {file_path.resolve()}")


def main():
    # patients = get_patients()
    rabbit_client = RabbitMQ()    
    rabbit_client.connect("patients")
    rabbit_client.consume("patients",traitement)

    # for patient in patients:
    #     patient_id = patient["id"]
    #     qr_directory = CDN_PATH / str(patient_id) / "qrcode"
    #     qr_directory.mkdir(parents=True, exist_ok=True)

    #     file_path = qr_directory / f"{patient_id}-qrcode.jpeg"
    #     if not file_path.is_file():
    #         image = qrcode.make(f"{CDN_LINK}/patients/{patient_id}")
    #         image.save(file_path)
    #         print(f"Image enregistrée ici : {file_path.resolve()}")


if __name__ == "__main__":
    try:
        main()
    except (KeyError, TypeError) as error:
        print(f"Données patient invalides : {error}")
    except (OSError, RuntimeError) as error:
        print(f"Erreur : {error}")
