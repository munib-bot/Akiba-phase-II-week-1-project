
import random

from django.core.management.base import BaseCommand, CommandError
from django.contrib.auth import get_user_model
from django.db import transaction

from documents.models import Category, Tag, Document


class Command(BaseCommand):
    help = "Generate sample categories, tags and 100 documents"

    @transaction.atomic
    def handle(self, *args, **options):

        # 1. Create 5 categories
        category_names = [
            "Technology",
            "Programming",
            "Database",
            "Cybersecurity",
            "Web Development",
        ]

        categories = []

        for name in category_names:
            category, created = Category.objects.get_or_create(
                name=name,
                defaults={"description": f"Articles about {name}"}
            )
            categories.append(category)

        self.stdout.write("5 categories are ready.")

        # 2. Create 10 tags
        tag_names = [
            "Python",
            "Django",
            "PostgreSQL",
            "HTML",
            "CSS",
            "JavaScript",
            "API",
            "Backend",
            "Security",
            "SQL",
        ]

        tags = []

        for name in tag_names:
            tag, created = Tag.objects.get_or_create(name=name)
            tags.append(tag)

        self.stdout.write("10 tags are ready.")

        # 3. Get available authors
        User = get_user_model()
        authors = list(User.objects.order_by("id")[:5])

        if not authors:
            raise CommandError(
                "No users found. Create a user before seeding documents."
            )

        if len(authors) < 5:
            self.stdout.write(
                self.style.WARNING(
                    f"Only {len(authors)} author(s) available."
                )
            )

        # 4. Generate 100 documents
        rng = random.Random(42)

        with transaction.atomic():
            for i in range(1, 101):

                category = categories[(i - 1) % len(categories)]
                author = authors[(i - 1) % len(authors)]

                document, created = Document.objects.update_or_create(
                    slug=f"sample-document-{i:04d}",
                    defaults={
                        "title": f"Sample Document {i:04d}",
                        "body": (
                            f"This is sample document number {i}. "
                            "It contains information about technology "
                            "and software development."
                        ),
                        "author": author,
                        "category": category,
                        "is_published": i % 2 == 0,
                        "views": rng.randint(0, 5000),
                    }
                )

                # Assign between 1 and 3 tags
                selected_tags = rng.sample(
                    tags,
                    rng.randint(1, 3)
                )

                document.tags.set(selected_tags)

        self.stdout.write(
            self.style.SUCCESS(
                "Database seeding completed successfully!"
            )
        )
        self.stdout.write("100 documents are ready.")
