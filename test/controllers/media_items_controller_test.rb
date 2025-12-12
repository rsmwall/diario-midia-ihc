require "test_helper"

class MediaItemsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get media_items_index_url
    assert_response :success
  end

  test "should get new" do
    get media_items_new_url
    assert_response :success
  end

  test "should get create" do
    get media_items_create_url
    assert_response :success
  end
end
