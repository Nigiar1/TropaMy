from django.shortcuts import render

from catalog.models import Products, Stockitems
from catalog.services import calculate_product_price


def product_list(request):
    products = Products.objects.all()

    for product in products:
        stock_items = Stockitems.objects.filter(productnameid=product)
        product.total_stock = sum(item.quantityfororder for item in stock_items)
        product.final_price = calculate_product_price(product)

        if product.total_stock > 5:
            product.stock_status = "Много"
        else:
            product.stock_status = "Мало"

    return render(request, "catalog/product_list.html", {"products": products})