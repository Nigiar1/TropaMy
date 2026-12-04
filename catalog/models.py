# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey and OneToOneField has `on_delete` set to the desired behavior
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from django.db import models


class Categories(models.Model):
    categoryid = models.AutoField(db_column='CategoryID', primary_key=True, blank=True)  # Field name made lowercase.
    category = models.TextField(db_column='Category', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Categories'


class Orderitems(models.Model):
    orderitemid = models.AutoField(db_column='OrderItemID', primary_key=True, blank=True)  # Field name made lowercase.
    orderid = models.ForeignKey('Orders', models.DO_NOTHING, db_column='OrderID')  # Field name made lowercase.
    stockitemid = models.ForeignKey('Stockitems', models.DO_NOTHING, db_column='StockItemID')  # Field name made lowercase.
    quantity = models.IntegerField(db_column='Quantity')  # Field name made lowercase.
    priceforquantity = models.TextField(db_column='PriceForQuantity')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'OrderItems'


class Orders(models.Model):
    orderid = models.AutoField(db_column='OrderID', primary_key=True, blank=True)  # Field name made lowercase.
    ordernumber = models.IntegerField(db_column='OrderNumber', blank=True, null=True)  # Field name made lowercase.
    orderdate = models.TextField(db_column='OrderDate', blank=True, null=True)  # Field name made lowercase.
    userid = models.ForeignKey('Users', models.DO_NOTHING, db_column='UserID')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Orders'


class Productions(models.Model):
    productionid = models.AutoField(db_column='ProductionID', primary_key=True, blank=True)  # Field name made lowercase.
    production = models.TextField(db_column='Production', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Productions'


class Products(models.Model):
    productid = models.AutoField(db_column='ProductID', primary_key=True, blank=True)  # Field name made lowercase.
    article = models.TextField(db_column='Article', unique=True)  # Field name made lowercase.
    subctegoryid = models.ForeignKey('Subcategories', models.DO_NOTHING, db_column='SubctegoryID')  # Field name made lowercase.
    image = models.TextField(db_column='Image', blank=True, null=True)  # Field name made lowercase.
    productname = models.TextField(db_column='ProductName', blank=True, null=True)  # Field name made lowercase.
    productionid = models.ForeignKey(Productions, models.DO_NOTHING, db_column='ProductionID')  # Field name made lowercase.
    description = models.TextField(db_column='Description', blank=True, null=True)  # Field name made lowercase.
    composition = models.TextField(db_column='Composition', blank=True, null=True)  # Field name made lowercase.
    price = models.TextField(db_column='Price', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Products'


class Roles(models.Model):
    roleid = models.AutoField(db_column='RoleID', primary_key=True, blank=True)  # Field name made lowercase.
    role = models.TextField(db_column='Role', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Roles'


class Stockitems(models.Model):
    stockitemid = models.AutoField(db_column='StockItemID', primary_key=True, blank=True)  # Field name made lowercase.
    productnameid = models.ForeignKey(Products, models.DO_NOTHING, db_column='ProductNameID')  # Field name made lowercase.
    variantid = models.ForeignKey('Variants', models.DO_NOTHING, db_column='VariantID')  # Field name made lowercase.
    quantityfororder = models.IntegerField(db_column='QuantityForOrder')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'StockItems'
        unique_together = (('productnameid', 'variantid'),)


class Subcategories(models.Model):
    subctegoryid = models.AutoField(db_column='SubctegoryID', primary_key=True, blank=True)  # Field name made lowercase.
    categoryid = models.ForeignKey(Categories, models.DO_NOTHING, db_column='CategoryID')  # Field name made lowercase.
    subcategory = models.TextField(db_column='Subcategory', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Subcategories'


class Users(models.Model):
    userid = models.AutoField(db_column='UserID', primary_key=True, blank=True)  # Field name made lowercase.
    lastname = models.TextField(db_column='LastName', blank=True, null=True)  # Field name made lowercase.
    name = models.TextField(db_column='Name', blank=True, null=True)  # Field name made lowercase.
    surname = models.TextField(db_column='Surname', blank=True, null=True)  # Field name made lowercase.
    login = models.TextField(db_column='Login', unique=True)  # Field name made lowercase.
    roleid = models.ForeignKey(Roles, models.DO_NOTHING, db_column='RoleID')  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Users'


class Variants(models.Model):
    variantid = models.AutoField(db_column='VariantID', primary_key=True, blank=True)  # Field name made lowercase.
    variants = models.TextField(db_column='Variants', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'Variants'
