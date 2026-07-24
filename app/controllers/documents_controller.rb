class DocumentsController < ApplicationController
    before_action :set_document, only: %i[ show edit update destroy ]

    # GET /documents or /documents.json
    def index
      @documents = Document.all
    end
  
    # GET /documents/1 or /documents/1.json
    def show
    end
  
    # GET /documents/new
    def new
      @document = Document.new
      
    end
  
    # GET /documents/1/edit
    def edit
    end
  
    # POST /documents or /documents.json
    def create
      @document = Document.new(document_params)
  
      respond_to do |format|
        if @document.save!
          format.html { redirect_to document_url(@document), notice: "Document was successfully created." }
          format.json { render :show, status: :created, location: @document}
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @document.errors, status: :unprocessable_entity }
        end
      end
    end

    def update
        respond_to do |format|
          if @document.update(document_params)
            format.html { redirect_to policy_url(@document.policy), notice: "Document was successfully updated." }
            format.json { render :show, status: :ok, location: @document }
          else
            format.html { render :edit, status: :unprocessable_entity }
            format.json { render json: @document.errors, status: :unprocessable_entity }
          end
        end
      end    

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_document
        @document = Document.find(params[:id])
      end
  
      # Only allow a list of trusted parameters through.
      def document_params
        params.require(:document).permit(:version, :user_id, :content, :status, :date_published, :policy_id)
      end

end

