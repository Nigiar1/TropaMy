from datetime import date
from decimal import Decimal

from django.contrib import messages
from django.db import OperationalError, transaction
from django.db.models import F, Max
from django.shortcuts import get_object_or_404, redirect, render
from django.views.decorators.http import require_http_methods, require_POST

from catalog import models


MANAGER = "Менеджер"
ADMIN = "Администратор"
CUSTOMER = "Авторизованный пользователь"
ORDER_DATE = "01.06.2027"

def calculate_product_price(product):
    price = product.price
    price_itog = price.replace(" ", "")
    price_itog = price_itog.replace(",", ".")
    base_price = Decimal(price_itog)
    # В учебной базе даты заказов хранятся строками в формате ДД.ММ.ГГГГ.
    may_has_order = models.Orderitems.objects.filter(
        stockitemid__productnameid=product,
        orderid__orderdate__endswith=".05.2027",
    ).exists()
    if may_has_order:
        return base_price
    else:
        return round(base_price * Decimal("0.75"), 2)

def product_list(request):
    products = models.Products.objects.select_related(
        'productionid', 'subctegoryid__categoryid'
    ).order_by('pk')
    for product in products:
        total_stock = 0
        stockitems = models.Stockitems.objects.filter(productnameid=product)
        for stockitem in stockitems:
            total_stock += stockitem.quantityfororder
        product.total_stock = total_stock
        product.final_price = calculate_product_price(product)
        if total_stock > 5:
            product.stock_status = "Много"
        else:
            product.stock_status = "Мало"
    return page(request, 'product_list', products=products, categories=models.Categories.objects.order_by('category'))

@transaction.atomic
def confirm_order(user, quantities, order_number=None):
    if not quantities:
        raise ValueError("Заказ пуст")
    if order_number is None:
        last_number = models.Orders.objects.aggregate(last=Max('ordernumber'))['last']
        order_number = (last_number or 0) + 1
    order = models.Orders.objects.create(
        userid=user,
        orderdate=ORDER_DATE,
        ordernumber=order_number
    )
    total = Decimal("0.00")
    for stock_item_id, quantity in quantities.items():
        stock_item = models.Stockitems.objects.get(pk=stock_item_id)
        if type(quantity) != int or quantity <= 0:
            raise ValueError("Число не подходит по-формату")
        if quantity > stock_item.quantityfororder:
            raise ValueError("Недостаточно товара")
        unit_price = calculate_product_price(stock_item.productnameid)
        models.Orderitems.objects.create(
            orderid=order,
            stockitemid=stock_item,
            quantity=quantity,
            priceforquantity=f"{unit_price:.2f}"
        )
        stock_item.quantityfororder -= quantity
        stock_item.save(update_fields=["quantityfororder"])
        total = total + quantity * unit_price
    return order, total


def current_user(request):
    user_id = request.session.get('shop_user_id')
    if user_id is not None:
        return models.Users.objects.select_related('roleid').filter(pk=user_id).first()
    return None


def is_staff(user):
    return user is not None and user.roleid.role in (MANAGER, ADMIN)


def page(request, template, status=200, **context):
    user = current_user(request)
    return render(request, f'catalog/{template}.html', {
        'shop_user': user,
        'is_shop_staff': is_staff(user),
        'is_shop_admin': user is not None and user.roleid.role == ADMIN,
        **context,
    }, status=status)


def no_access(request):
    return page(request, 'notice', status=403, title='Доступ закрыт',
                detail='Войдите под логином с нужной ролью и повторите действие.')


@require_http_methods(['GET', 'POST'])
def login_view(request):
    if request.method == 'POST':
        login = request.POST.get('login', '').strip()
        user = models.Users.objects.filter(login=login).first() if login else None
        if user is not None:
            request.session.flush()
            request.session['shop_user_id'] = user.pk
            if is_staff(user):
                return redirect('orders')
            return redirect('products')
        messages.error(request, 'Логин не найден. Проверьте написание и попробуйте ещё раз.')
        return page(request, 'login', login=login)
    return page(request, 'login')


@require_POST
def logout_view(request):
    request.session.flush()
    return redirect('products')


def requested_quantity(value, available):
    try:
        quantity = int(value)
    except (TypeError, ValueError):
        raise ValueError('Введите целое количество.') from None
    if quantity <= 0:
        raise ValueError('Количество должно быть больше нуля.')
    if quantity > available:
        raise ValueError(f'В наличии {available} шт. Уменьшите количество или выберите другое исполнение.')
    return quantity


@require_http_methods(['GET', 'POST'])
def product_detail(request, product_id):
    if current_user(request) is None:
        return redirect('login')
    product = get_object_or_404(models.Products, pk=product_id)
    stock_items = models.Stockitems.objects.filter(productnameid=product).select_related('variantid').order_by('pk')
    if request.method == 'POST':
        selected = next((item for item in stock_items if str(item.pk) == request.POST.get('stock_item')), None)
        if selected is None:
            messages.error(request, 'Выберите исполнение товара.')
        else:
            cart = request.session.get('cart', {})
            key = str(selected.pk)
            in_cart = cart.get(key, 0)
            try:
                quantity = requested_quantity(request.POST.get('quantity'), max(0, selected.quantityfororder - in_cart))
            except ValueError as error:
                messages.error(request, str(error))
            else:
                cart[key] = in_cart + quantity
                request.session['cart'] = cart
                messages.success(request, 'Позиция добавлена в корзину.')
                return redirect('cart')
    return page(request, 'product_detail', product=product, stock_items=stock_items,
                available_items=[item for item in stock_items if item.quantityfororder > 0],
                price=calculate_product_price(product))


@require_http_methods(['GET', 'POST'])
def cart_view(request):
    user = current_user(request)
    if user is None:
        return redirect('login')
    cart = request.session.get('cart', {})
    if request.method == 'POST':
        action = request.POST.get('action')
        key = request.POST.get('stock_item', '')
        if action == 'cancel':
            request.session.pop('cart', None)
            messages.info(request, 'Черновик заказа отменён.')
            return redirect('products')
        if action == 'remove' and key in cart:
            del cart[key]
            request.session['cart'] = cart
        if action == 'update' and key in cart:
            item = get_object_or_404(models.Stockitems, pk=key)
            try:
                cart[key] = requested_quantity(request.POST.get('quantity'), item.quantityfororder)
            except ValueError as error:
                messages.error(request, str(error))
            else:
                request.session['cart'] = cart
        return redirect('cart')

    lines = []
    total = Decimal('0.00')
    stock_items = models.Stockitems.objects.filter(pk__in=cart).select_related('productnameid', 'variantid').order_by('pk')
    for item in stock_items:
        quantity = cart[str(item.pk)]
        price = calculate_product_price(item.productnameid)
        line_total = price * quantity
        total += line_total
        lines.append({'stock_item': item, 'quantity': quantity, 'price': price, 'total': line_total})
    customers = models.Users.objects.filter(roleid__role=CUSTOMER).order_by('lastname', 'name', 'pk') if is_staff(user) else []
    return page(request, 'cart', lines=lines, total=total, customers=customers)


@require_POST
def checkout(request):
    user = current_user(request)
    if user is None:
        return redirect('login')
    customer = user
    if is_staff(user):
        customer_id = request.POST.get('customer', '')
        customer = None
        if customer_id.isdecimal() and len(customer_id) <= 18:
            customer = models.Users.objects.filter(pk=int(customer_id), roleid__role=CUSTOMER).first()
        if customer is None:
            messages.error(request, 'Выберите клиента, для которого оформляется заказ.')
            return redirect('cart')
    cart = request.session.get('cart', {})
    try:
        order, total = confirm_order(customer, cart)
    except (ValueError, models.Stockitems.DoesNotExist) as error:
        detail = str(error) if isinstance(error, ValueError) else 'Товар больше не доступен.'
        messages.error(request, f'{detail} Проверьте позиции и подтвердите заказ снова.')
        return redirect('cart')
    except OperationalError:
        messages.error(request, 'Не удалось сохранить заказ. Попробуйте подтвердить его ещё раз.')
        return redirect('cart')
    request.session.pop('cart', None)
    messages.success(request, f'Заказ №{order.ordernumber} оформлен. Сумма: {total:.2f} ₽.')
    return redirect('order_detail', order_id=order.pk)


def orders_view(request):
    if not is_staff(current_user(request)):
        return no_access(request)
    orders = models.Orders.objects.select_related('userid').order_by('-pk')
    return page(request, 'orders', orders=orders)


def order_detail(request, order_id):
    user = current_user(request)
    if user is None:
        return redirect('login')
    order = get_object_or_404(models.Orders.objects.select_related('userid'), pk=order_id)
    if order.userid_id != user.pk and not is_staff(user):
        return no_access(request)
    items = models.Orderitems.objects.filter(orderid=order).select_related(
        'stockitemid__productnameid__productionid', 'stockitemid__variantid'
    ).order_by('pk')
    total = Decimal('0.00')
    for item in items:
        item.unit_price = Decimal(item.priceforquantity.replace(' ', '').replace(',', '.'))
        total += item.unit_price * item.quantity
    date_parts = (order.orderdate or '').split('.')
    date_value = '-'.join(reversed(date_parts)) if len(date_parts) == 3 else ''
    return page(request, 'order_detail', order=order, items=items, total=total, date_value=date_value)


@require_POST
def change_order_date(request, order_id):
    user = current_user(request)
    if user is None or user.roleid.role != ADMIN:
        return no_access(request)
    order = get_object_or_404(models.Orders, pk=order_id)
    try:
        new_date = date.fromisoformat(request.POST.get('date', ''))
    except ValueError:
        messages.error(request, 'Укажите корректную дату заказа.')
    else:
        order.orderdate = new_date.strftime('%d.%m.%Y')
        order.save(update_fields=['orderdate'])
        messages.success(request, 'Дата заказа изменена.')
    return redirect('order_detail', order_id=order.pk)


def restore_stock(item):
    models.Stockitems.objects.filter(pk=item.stockitemid_id).update(
        quantityfororder=F('quantityfororder') + item.quantity
    )


@require_http_methods(['GET', 'POST'])
@transaction.atomic
def delete_order(request, order_id):
    if not is_staff(current_user(request)):
        return no_access(request)
    order = get_object_or_404(models.Orders, pk=order_id)
    if request.method == 'POST':
        items = models.Orderitems.objects.filter(orderid=order)
        for item in items:
            restore_stock(item)
        items.delete()
        order.delete()
        messages.success(request, 'Заказ удалён. Товары возвращены на склад.')
        return redirect('orders')
    return page(request, 'confirm_delete', title=f'Удалить заказ №{order.ordernumber}',
                detail='Заказ будет удалён, а все его позиции вернутся на склад.', order=order)


@require_http_methods(['GET', 'POST'])
@transaction.atomic
def delete_order_item(request, order_id, item_id):
    user = current_user(request)
    if user is None or user.roleid.role != ADMIN:
        return no_access(request)
    item = get_object_or_404(models.Orderitems, pk=item_id, orderid_id=order_id)
    if request.method == 'POST':
        restore_stock(item)
        item.delete()
        messages.success(request, 'Позиция удалена. Товар возвращён на склад.')
        return redirect('order_detail', order_id=order_id)
    return page(request, 'confirm_delete', title='Удалить позицию заказа',
                detail='Позиция будет удалена из заказа, а её количество вернётся на склад.', order=item.orderid)
