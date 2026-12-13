require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @product = Product.create!(name: "Coffee mug")
  end

  test "the home page lists products" do
    get root_url
    assert_response :success
    assert_select "a", text: "Coffee mug"
  end

  test "shows a product" do
    get product_url(@product)
    assert_response :success
    assert_select "h1", "Coffee mug"
  end

  test "creates a product" do
    assert_difference("Product.count") do
      post products_url, params: { product: { name: "T-Shirt" } }
    end
    assert_redirected_to product_url(Product.last)
  end

  test "shows the form again when the name is missing" do
    assert_no_difference("Product.count") do
      post products_url, params: { product: { name: "" } }
    end
    assert_response :unprocessable_entity
    assert_select "p", "Name can't be blank"
  end

  test "updates a product" do
    patch product_url(@product), params: { product: { name: "Tea mug" } }
    assert_redirected_to product_url(@product)
    assert_equal "Tea mug", @product.reload.name
  end

  test "deletes a product" do
    assert_difference("Product.count", -1) do
      delete product_url(@product)
    end
    assert_redirected_to products_url
  end
end
