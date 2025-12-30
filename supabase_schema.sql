-- Create a table for the main session details (Top Section & Procurement)
CREATE TABLE cnc_sessions (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    
    -- Top Section Data
    machine_id TEXT,
    tool_material_code TEXT,
    tool_description TEXT,
    project_name TEXT,
    tool_supplier TEXT,
    no_of_pass_part TEXT,
    op10 TEXT,
    op20 TEXT,
    op30 TEXT,
    op40 TEXT,
    dimensions_spec TEXT,
    
    -- Procurement Section Data
    procurement_type TEXT,
    fixed_tool_life TEXT,
    balance_tool_life TEXT,
    on_hand_stock TEXT
);

-- Create a table for the log entries (linked to a session)
CREATE TABLE cnc_logs (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    session_id UUID REFERENCES cnc_sessions(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    
    -- Log Entry Data
    date_entry TEXT, -- Storing as text for simplicity based on current frontend usage, can be DATE
    spindle_speed TEXT,
    feed TEXT,
    depth_of_cut TEXT,
    wrs_code TEXT,
    production_quantity TEXT,
    actual_tool_life TEXT,
    operator_name TEXT,
    edge_chipping TEXT,
    surface_finish_quality TEXT,
    wear TEXT,
    dimension_drift TEXT
);

-- Enable Row Level Security (RLS)
ALTER TABLE cnc_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE cnc_logs ENABLE ROW LEVEL SECURITY;

-- Create policies to allow access (For now, open access since no auth is implemented yet)
-- WARNING: In a production app, you should restrict this to authenticated users.
CREATE POLICY "Allow public access to cnc_sessions" ON cnc_sessions
    FOR ALL USING (true) WITH CHECK (true);

CREATE POLICY "Allow public access to cnc_logs" ON cnc_logs
    FOR ALL USING (true) WITH CHECK (true);
