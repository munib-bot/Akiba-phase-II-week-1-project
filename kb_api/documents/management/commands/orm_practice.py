from django.core.management.base import BaseCommand
from django.db.models import Count
from django.test import tag
from documents.models import Document, Category, Tag


class Command(BaseCommand):

    def handle(self, *args, **kwargs):
        print(Tag.objects.all())

        # 1. Retrieve all documents
        print(Document.objects.all())

        # 2. Published documents
        print(Document.objects.filter(is_published=True))

        # 3. Unpublished documents
        print(Document.objects.filter(is_published=False))

        # 4. Documents containing Django
        print(Document.objects.filter(title__icontains="Django"))

        # 5. Latest 10 documents
        print(Document.objects.order_by('-created_at')[:10])

        # 6. More than 100 views
        print(Document.objects.filter(views__gt=100))

        # 7. Documents in Programming category
        print(Document.objects.filter(category__name="Programming"))

        # 8. Zero views
        print(Document.objects.filter(views=0))

        # 9. Count published documents
        print(Document.objects.filter(is_published=True).count())

        # 10. Categories with more than 5 documents
        print(Category.objects.annotate(
            total_documents=Count('documents')
        ).filter(total_documents__gt=5))