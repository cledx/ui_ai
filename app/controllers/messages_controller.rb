class MessagesController < ApplicationController

  def create
    @message = Message.new(message_params)
    @ui_component = UiComponent.find(params[:ui_component_id])

    redirect_to ui_component_path(@ui_component)

    
  end


  private

  def message_params
  params.require(:message).permit(:content, :framework, :styling)
  end

end
