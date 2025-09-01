@basket
Feature: Basket
  In order to buy products
  As a customer
  I want to add items to the basket, review them, update quantities, proceed to checkout, and remove them

  Background:
    Given the user is on the product details page for "Sheet Sander"

  @add
  Scenario: Add a product to the basket from PDP
    When the user adds the product "Sheet Sander" to the basket
    Then a confirmation message "Product added to shopping cart." should be displayed
    And the basket badge should increase by "1"
    And the product details page should remain visible

  @update
  Scenario: Update product quantity in the cart
    Given the cart contains "Sheet Sander" with quantity "1"
    And the user is on the cart page
    When the user updates the quantity of "Sheet Sander" to "3"
    Then the cart should display "Sheet Sander" with quantity "3"
    And the line total should equal the unit price multiplied by "3"
    And the overall total should be updated accordingly

  @remove
  Scenario: Remove the last item from the cart
    Given the cart contains "Sheet Sander" with quantity "1"
    And the user is on the cart page
    When the user removes "Sheet Sander" from the cart
    Then the cart page should display the message:
      """
      The cart is empty. Nothing to display.
      """
    And no products should be listed in the cart