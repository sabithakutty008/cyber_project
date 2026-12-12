import re

print("===== FAKE EMAIL DETECTOR =====")

email = input("Enter Email Address: ")

pattern = r'^[\w.-]+@[\w.-]+\.\w+$'

if re.match(pattern, email):
    domain = email.split("@")[1]

    print("\nEmail:", email)
    print("Domain:", domain)

    suspicious = ["fake.com", "tempmail.com",
                  "test.com", "mailinator.com"]

    if domain.lower() in suspicious:
        print("Result: Suspicious Email!")
    else:
        print("Result: Email format is valid.")
        print("Further header verification is required.")
else:
    print("Result: Invalid Email Address!")
