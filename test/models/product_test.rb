require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "is valid with a name" do
    assert Product.new(name: "T-Shirt").valid?
  end

  test "needs a name" do
    product = Product.new(name: "")
    assert_not product.valid?
    assert_includes product.errors[:name], "can't be blank"
  end
end
