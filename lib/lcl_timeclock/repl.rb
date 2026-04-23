require 'readline'

module LclTimeclock
  class REPL
    COMMANDS = %w[/in /out /status /sync /help /exit]

    def self.run
      UI.splash
      UI.display_help
      comp = proc { |s| COMMANDS.grep(/^#{Regexp.escape(s)}/) }
      Readline.completion_append_character = " "
      Readline.completion_proc = comp

      loop do
        prompt = "\e[1m\e[34mtimeclock \e[36m>\e[0m "
        input = Readline.readline(prompt, true)
        break if input.nil? || input == '/exit' || input == 'exit'
        next if input.strip.empty?

        begin
          parts = input.split
          cmd = parts.shift
          case cmd
          when '/in'      then Clock.clock_in(parts)
          when '/out'     then Clock.clock_out(parts)
          when '/sync'    then Clock.sync_data(parts)
          when '/help'    then UI.display_help
          else
            puts "Unknown command: #{cmd}. Type /help."
          end
        rescue StandardError => e
          UI.error(e.message)
        end
      end
    end
  end
end
