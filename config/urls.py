from django.contrib import admin
from django.urls import path

from catalog import views

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', views.product_list, name='home'),
    path('catalog/', views.product_list, name='products'),
    path('login/', views.login_view, name='login'),
    path('logout/', views.logout_view, name='logout'),
    path('catalog/<int:product_id>/', views.product_detail, name='product_detail'),
    path('cart/', views.cart_view, name='cart'),
    path('cart/confirm/', views.checkout, name='checkout'),
    path('orders/', views.orders_view, name='orders'),
    path('orders/<int:order_id>/', views.order_detail, name='order_detail'),
    path('orders/<int:order_id>/date/', views.change_order_date, name='order_date'),
    path('orders/<int:order_id>/delete/', views.delete_order, name='order_delete'),
    path('orders/<int:order_id>/items/<int:item_id>/delete/', views.delete_order_item, name='order_item_delete'),
]
