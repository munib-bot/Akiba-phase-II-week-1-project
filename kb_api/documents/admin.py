from django.contrib import admin
from .models import Category, Tag, Document

# Register Category model
admin.site.register(Category)

# Register Tag model
admin.site.register(Tag)


# Customize Document admin interface
@admin.register(Document)
class DocumentAdmin(admin.ModelAdmin):

    # Display document columns
    list_display = ('title', 'category', 'created_at')

    # Add filtering options
    list_filter = ('category', 'created_at')

    # Add search functionality
    search_fields = ('title', 'description')