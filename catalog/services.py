from decimal import Decimal

from django.db import transaction
from django.db.models import Max

from catalog.models import Orderitems, Orders, Stockitems


def calculate_product_price(product):
    price = Decimal(product.price.replace(" ", "").replace(",", "."))
    has_may_order = Orderitems.objects.filter(
        stockitemid__productnameid=product,
        orderid__orderdate__endswith=".05.2027",
    ).exists()

    if has_may_order:
        return price

    return round(price * Decimal("0.75"), 2)


def validate_quantity(quantity, available_stock):
    if type(quantity) != int or quantity <= 0:
        raise ValueError("Количество должно быть целым числом больше нуля")

    if quantity > available_stock:
        raise ValueError("Недостаточно товара на складе")


@transaction.atomic
def confirm_order(user, quantities):
    if not quantities:
        raise ValueError("Добавьте хотя бы одну позицию")

    last_number = Orders.objects.aggregate(last_number=Max("ordernumber"))
    order = Orders.objects.create(
        ordernumber=(last_number["last_number"] or 0) + 1,
        orderdate="01.06.2027",
        userid=user,
    )

    total = Decimal("0.00")

    for stock_item_id, quantity in quantities.items():
        stock_item = Stockitems.objects.get(pk=stock_item_id)
        validate_quantity(quantity, stock_item.quantityfororder)
        unit_price = calculate_product_price(stock_item.productnameid)

        Orderitems.objects.create(
            orderid=order,
            stockitemid=stock_item,
            quantity=quantity,
            priceforquantity=f"{unit_price:.2f}",
        )

        stock_item.quantityfororder -= quantity
        stock_item.save(update_fields=["quantityfororder"])
        total += unit_price * quantity

    return order, total