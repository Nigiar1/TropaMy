from django.contrib import admin
from django.urls import path
from catalog.views import product_list

urlpatterns = [
    path('admin/', admin.site.urls),
    path('catalog/', product_list, name='products'),
]
