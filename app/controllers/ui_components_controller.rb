class UiComponentsController < ApplicationController
  before_action :find_ui, only: [:show]
  
  def index
    @ui_components = current_user.ui_components.all
    if UiComponent.last.html == "No HTML Yet"
      @ui_component = UiComponent.last
    else
      @ui_component = UiComponent.new({
        user_id: current_user.id,
        framework: "bootstrap",
        styling: "scss",
        html: "No HTML Yet",
        css: "No CSS Yet"
      })
    end
    @ui_component.save!
    @message = Message.new()
  end

  def show
    @message = Message.new
    @message.ui_component_id = @ui_component.id
    @message.framework = @ui_component.framework
    @message.styling = @ui_component.styling
  end

  private

  def ui_params
    params.permit(:ui_component).require(:html, :css)
  end
  
  def find_ui
    @ui_component = UiComponent.find(params[:id])
  end

  def chat
    
  end
end
