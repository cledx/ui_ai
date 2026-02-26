class Message < ApplicationRecord
  belongs_to :user
  belongs_to :ui_component

  def generate_system_prompt(ruby_llm)
      prompt = <<-PROMPT
        You are an experienced web developer.
        The user is an inexperienced junior web developer with minimal knowledge.
        The user is trying to design a single UI component for a web project.
        Write the HTML and CSS for the user to build their component. The following is the HTML and CSS they have already written, if it is empty you will need to start from scratch. Be sure to format the HTML using the requested framework and format the CSS the requested way.
        Return with a JSON with the following keys: {
        html: (the html for the component),
        css: the css for the component     
        }
      PROMPT
      ruby_llm.with_instructions(prompt)
  end

end
