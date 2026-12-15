import random
import string

from faker import Faker


class FakerLibrary:
    def __init__(self, locale="en_CA"):
        self.fake = Faker(locale)

    def generate_fake_user(self, prior_member=None, password="TestPass123!"):
        first = self.fake.first_name()
        # Spaceport builds the username from letters in preferred + last name,
        # so the unique suffix must be letters only.
        last = f"{self.fake.last_name()}-{self._letters()}"
        preferred = self.fake.first_name()
        email = f"{first.lower()}.{last.lower()}.{self._token()}@example.test"
        chosen_prior = (
            prior_member if prior_member is not None else random.choice([True, False])
        )
        return {
            "first_name": first,
            "last_name": last,
            "preferred_name": preferred,
            "email": email,
            "prior_member": self._to_bool(chosen_prior),
            "password": password,
            "confirm_password": password,
        }

    def generate_fake_class(self):
        topic = random.choice(
            [
                "Laser Cutter Basics",
                "3D Printing Fundamentals",
                "Woodshop Safety",
                "Electronics Soldering 101",
                "CNC Router Intro",
                "Vinyl Cutter Basics",
                "Sewing Machine Intro",
            ]
        )
        return {
            "title": f"{topic} {self._token(4).upper()}",
            "instructor": self.fake.name(),
            "capacity": random.randint(4, 16),
            "waitlist": random.randint(0, 6),
            "description": self.fake.sentence(nb_words=14),
        }

    def generate_multiple_fake_users(
        self, count=3, prior_member=None, password="TestPass123!"
    ):
        return [
            self.generate_fake_user(prior_member=prior_member, password=password)
            for _ in range(int(count))
        ]

    def generate_signup_payload(
        self,
        password="TestPass123!",
        confirm_password=None,
        prior_member=False,
        ready_to_pay=True,
        share_photo=True,
    ):

        user = self.generate_fake_user(prior_member=prior_member, password=password)
        user["confirm_password"] = (
            confirm_password if confirm_password is not None else password
        )
        user["ready_to_pay"] = self._to_bool(ready_to_pay)
        user["share_photo"] = self._to_bool(share_photo)
        return user

    def _token(self, length=6):
        alphabet = string.ascii_lowercase + string.digits
        return "".join(random.choice(alphabet) for _ in range(length))

    def _letters(self, length=6):
        return "".join(random.choice(string.ascii_lowercase) for _ in range(length))

    def _to_bool(self, value):
        if isinstance(value, bool):
            return value
        return str(value).strip().lower() in {"true", "1", "yes", "y"}
