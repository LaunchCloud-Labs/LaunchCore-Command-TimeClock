module LclTimeclock
  class DB
    def self.connect(tenant_id)
      return LclTimeclock.db if LclTimeclock.db
      db_path = File.expand_path("../../data/#{tenant_id}_timeclock.sqlite", __dir__)
      FileUtils.mkdir_p(File.dirname(db_path))
      db = SQLite3::Database.new(db_path)
      db.results_as_hash = true
      
      db.execute "CREATE TABLE IF NOT EXISTS shifts (id INTEGER PRIMARY KEY, email TEXT, task TEXT, start_time INTEGER, end_time INTEGER, duration REAL, status TEXT DEFAULT 'OPEN');"
      
      LclTimeclock.db = db
      db
    end
  end
end
