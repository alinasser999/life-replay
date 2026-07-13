class EnvConfig {
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://zbqjovbnzymwlogxbquh.supabase.co',
  );
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpicWpvdmJuenltd2xvZ3hicXVoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4NDM0ODMsImV4cCI6MjA5OTQxOTQ4M30.5_19-Gm1s_h5H-ZmL2daI4cde0aNmj0Yj6cC3HoZEHI',
  );
}
