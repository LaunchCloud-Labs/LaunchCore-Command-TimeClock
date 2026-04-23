require 'sqlite3'
require 'json'
require 'fileutils'

module LclTimeclock
  LIB_DIR = File.expand_path('lcl_timeclock', __dir__)
  
  autoload :DB,       File.join(LIB_DIR, 'db')
  autoload :Clock,    File.join(LIB_DIR, 'clock')
  autoload :UI,       File.join(LIB_DIR, 'ui')

  class << self
    attr_accessor :db, :auth_claims
  end
end
