class MessagesController < ApplicationController

  def create
    @message = Message.new(message_params)
    @ui_component = UiComponent.find(params[:ui_component_id])
    @message.ui_component_id = @ui_component.id
    @ui_component.update!(
      framework: @message.framework, 
      styling: @message.styling
      )
    @message.save!
    
    redirect_to ui_component_path(@ui_component), status: :see_other
  end


  private

  def message_params
  params.require(:message).permit(:content, :framework, :styling)
  end

end
