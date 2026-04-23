module LclTimeclock
  class UI
    CYAN   = "\e[36m"
    GREEN  = "\e[32m"
    RED    = "\e[31m"
    BLUE   = "\e[34m"
    MUTED  = "\e[90m"
    BOLD   = "\e[1m"
    RESET  = "\e[0m"

    def self.header(text)
      puts "\n#{BOLD}#{BLUE}" + "━" * 60 + "#{RESET}"
      puts "  #{BOLD}#{CYAN}#{text.upcase}#{RESET}"
      puts "#{BOLD}#{BLUE}" + "━" * 60 + "#{RESET}"
    end

    def self.success(msg) ; puts "  #{GREEN}✓#{RESET} #{msg}" ; end
    def self.error(msg)   ; puts "  #{RED}✘#{RESET} #{msg}" ; end

    def self.splash
      puts "#{BLUE}#{BOLD}"
      puts "  _____ _                ____ _            _"
      puts " |_   _(_)_ __ ___   / ___| | ___   ___| | _"
      puts "   | | | | '_ ' _ \\ | |   | |/ _ \\ / __| |/ /"
      puts "   | | | | | | | | || |___| | (_) | (__|   <"
      puts "   |_| |_|_| |_| |_| \\____|_|\\___/ \\___|_|\\_\\"
      puts "#{RESET}"
      puts "        #{CYAN}LaunchCore TimeClock Spoke v1.0#{RESET}"
      puts "        #{MUTED}High-Accuracy Labor Tracking#{RESET}"
      puts "  " + "#{BLUE}━" * 60 + "#{RESET}"
    end

    def self.display_help
      self.header("TimeClock Reference")
      puts "  #{BOLD}COMMANDS:#{RESET}"
      puts "  /in [TASK]      Clock into a new shift."
      puts "  /out            Clock out of your current shift."
      puts "  /status         Show your current shift status."
      puts "  /sync [EMAIL]   Export hours for Payroll Spoke."
      puts "  /help           Show this guide."
      puts "  /exit           Return to Hub."
    end
  end
end
