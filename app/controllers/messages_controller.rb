

class MessagesController < ApplicationController
  
  def create
    @message = Message.new(message_params)
    @ui_component = UiComponent.find(params[:ui_component_id])
    @message.user = @ui_component.user
    @message.ui_component_id = @ui_component.id
    @ui_component.update!(
      framework: @message.framework, 
      styling: @message.styling
      )
    @message.save!
    parsed_response = generate_component
    @ui_component.update!(
      html: parsed_response["html"],
      css: parsed_response["css"]
    )
    redirect_to ui_component_path(@ui_component), status: :see_other
  end


  private

  def message_params
  params.require(:message).permit(:content, :framework, :styling)
  end

  def generate_component
    ruby_llm = RubyLLM.chat
    @message.generate_system_prompt(ruby_llm)
    @ui_component.framework == "none" ? framework = "only HTML and CSS" : framework = "Bootstrap"
    user_data = "The HTML (Please use #{framework}): #{@ui_component.html}/n The CSS (Please format as #{@ui_component.styling}): #{@ui_component.css}/n The User's request: #{@message.content}"
    ai_message = ruby_llm.ask(user_data)
    valid_response = false
    until valid_response
      begin
        parsed = JSON.parse(ai_message.content)
        if parsed.is_a?(Hash) && parsed.key?("html") && parsed.key?("css")
          parsed_json = parsed
          valid_response = true
        else
          ai_message = ruby_llm.ask("#{ai_message.content} (SYSTEM MESSAGE): ERROR, PREVIOUS RESPONSE DOES NOT CONTAIN html AND css KEYS /n #{user_data}")
        end

        rescue JSON::ParserError
          ai_message = ruby_llm.ask("#{ai_message.content} (SYSTEM MESSAGE): ERROR, PREVIOUS RESPONSE NOT A JSON /n #{user_data}")
      end
    end
    return parsed
  end 
end
