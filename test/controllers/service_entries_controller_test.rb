require "test_helper"

class ServiceEntriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @service_entry = service_entries(:one)
  end

  test "should get index" do
    get service_entries_url
    assert_response :success
  end

  test "should get new" do
    get new_service_entry_url
    assert_response :success
  end

  test "should create service_entry" do
    assert_difference("ServiceEntry.count") do
      post service_entries_url, params: { service_entry: { description: @service_entry.description, name: @service_entry.name, url: @service_entry.url } }
    end

    assert_redirected_to service_entry_url(ServiceEntry.last)
  end

  test "should show service_entry" do
    get service_entry_url(@service_entry)
    assert_response :success
  end

  test "should get edit" do
    get edit_service_entry_url(@service_entry)
    assert_response :success
  end

  test "should update service_entry" do
    patch service_entry_url(@service_entry), params: { service_entry: { description: @service_entry.description, name: @service_entry.name, url: @service_entry.url } }
    assert_redirected_to service_entry_url(@service_entry)
  end

  test "should destroy service_entry" do
    assert_difference("ServiceEntry.count", -1) do
      delete service_entry_url(@service_entry)
    end

    assert_redirected_to service_entries_url
  end
end
