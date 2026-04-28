class ServiceEntriesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_service_entry, only: %i[ show edit update destroy ]

  # GET /service_entries or /service_entries.json
  def index
    @service_entries = ServiceEntry.all
  end

  # GET /service_entries/1 or /service_entries/1.json
  def show
  end

  # GET /service_entries/new
  def new
    @service_entry = ServiceEntry.new
  end

  # GET /service_entries/1/edit
  def edit
  end

  # POST /service_entries or /service_entries.json
  def create
    @service_entry = ServiceEntry.new(service_entry_params)

    respond_to do |format|
      if @service_entry.save
        format.html { redirect_to @service_entry, notice: "Service entry was successfully created." }
        format.json { render :show, status: :created, location: @service_entry }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @service_entry.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /service_entries/1 or /service_entries/1.json
  def update
    respond_to do |format|
      if @service_entry.update(service_entry_params)
        format.html { redirect_to @service_entry, notice: "Service entry was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @service_entry }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @service_entry.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /service_entries/1 or /service_entries/1.json
  def destroy
    @service_entry.destroy!

    respond_to do |format|
      format.html { redirect_to service_entries_path, notice: "Service entry was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_service_entry
      @service_entry = ServiceEntry.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def service_entry_params
      params.expect(service_entry: [ :name, :url, :description, :image ])
    end
end
