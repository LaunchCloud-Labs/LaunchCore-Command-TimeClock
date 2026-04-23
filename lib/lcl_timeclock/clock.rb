module LclTimeclock
  class Clock
    def self.clock_in(args)
      tenant_id = args.shift || 'LCL'
      task = args.join(' ') || "General Operations"
      email = LclTimeclock.auth_claims['email']
      
      db = LclTimeclock::DB.connect(tenant_id)
      
      # Check for already open shift
      open_shift = db.get_first_row("SELECT id FROM shifts WHERE email = ? AND status = 'OPEN'", [email])
      if open_shift
        puts "  ✘ Already clocked in. Finish your current shift first."
        return
      end

      db.execute("INSERT INTO shifts (email, task, start_time, status) VALUES (?, ?, ?, 'OPEN')", 
                 [email, task, Time.now.to_i])
      puts "  ✓ Clocked IN: #{task}"
    end

    def self.clock_out(args)
      tenant_id = args.shift || 'LCL'
      email = LclTimeclock.auth_claims['email']
      db = LclTimeclock::DB.connect(tenant_id)
      
      shift = db.get_first_row("SELECT * FROM shifts WHERE email = ? AND status = 'OPEN'", [email])
      unless shift
        puts "  ✘ No open shift found for #{email}."
        return
      end

      end_time = Time.now.to_i
      duration = (end_time - shift['start_time']).to_f / 3600.0
      
      db.execute("UPDATE shifts SET end_time = ?, duration = ?, status = 'CLOSED' WHERE id = ?", 
                 [end_time, duration.round(2), shift['id']])
      
      puts "  ✓ Clocked OUT. Duration: #{duration.round(2)} hours."
    end
    
    def self.sync_data(args)
      tenant_id = args.shift || 'LCL'
      email = args.shift
      db = LclTimeclock::DB.connect(tenant_id)
      
      # Export CLOSED shifts for payroll Spoke to consume
      shifts = db.execute("SELECT * FROM shifts WHERE email = ? AND status = 'CLOSED'", [email])
      puts JSON.generate({ status: 'ok', email: email, shifts: shifts })
    end
  end
end
