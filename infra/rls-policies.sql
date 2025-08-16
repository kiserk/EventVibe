-- EventVibe Row Level Security (RLS) Policies
-- These policies ensure users can only access their own data

-- Profiles policies
CREATE POLICY "Users can view own profile" ON public.profiles
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own profile" ON public.profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile" ON public.profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

-- Contacts policies
CREATE POLICY "Users can view own contacts" ON public.contacts
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own contacts" ON public.contacts
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own contacts" ON public.contacts
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own contacts" ON public.contacts
  FOR DELETE USING (auth.uid() = user_id);

-- Lists policies
CREATE POLICY "Users can view own lists" ON public.lists
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own lists" ON public.lists
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own lists" ON public.lists
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own lists" ON public.lists
  FOR DELETE USING (auth.uid() = user_id);

-- List contacts policies
CREATE POLICY "Users can view own list contacts" ON public.list_contacts
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.lists 
      WHERE lists.id = list_contacts.list_id 
      AND lists.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can insert own list contacts" ON public.list_contacts
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.lists 
      WHERE lists.id = list_contacts.list_id 
      AND lists.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can delete own list contacts" ON public.list_contacts
  FOR DELETE USING (
    EXISTS (
      SELECT 1 FROM public.lists 
      WHERE lists.id = list_contacts.list_id 
      AND lists.user_id = auth.uid()
    )
  );

-- Events policies
CREATE POLICY "Users can view own events" ON public.events
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can view public events" ON public.events
  FOR SELECT USING (is_public = true);

CREATE POLICY "Users can insert own events" ON public.events
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own events" ON public.events
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own events" ON public.events
  FOR DELETE USING (auth.uid() = user_id);

-- Messages policies
CREATE POLICY "Users can view own messages" ON public.messages
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own messages" ON public.messages
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own messages" ON public.messages
  FOR UPDATE USING (auth.uid() = user_id);

-- Broadcasts policies
CREATE POLICY "Users can view own broadcasts" ON public.broadcasts
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own broadcasts" ON public.broadcasts
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own broadcasts" ON public.broadcasts
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete own broadcasts" ON public.broadcasts
  FOR DELETE USING (auth.uid() = user_id);

-- RSVPs policies
CREATE POLICY "Users can view RSVPs for own events" ON public.rsvps
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.events 
      WHERE events.id = rsvps.event_id 
      AND events.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can view RSVPs for public events" ON public.rsvps
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.events 
      WHERE events.id = rsvps.event_id 
      AND events.is_public = true
    )
  );

CREATE POLICY "Anyone can insert RSVPs for public events" ON public.rsvps
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.events 
      WHERE events.id = rsvps.event_id 
      AND events.is_public = true
    )
  );

CREATE POLICY "Users can update RSVPs for own events" ON public.rsvps
  FOR UPDATE USING (
    EXISTS (
      SELECT 1 FROM public.events 
      WHERE events.id = rsvps.event_id 
      AND events.user_id = auth.uid()
    )
  );

-- Logs policies
CREATE POLICY "Users can view own logs" ON public.logs
  FOR SELECT USING (auth.uid() = user_id OR user_id IS NULL);

CREATE POLICY "Users can insert logs" ON public.logs
  FOR INSERT WITH CHECK (true);

-- Function to automatically create profile on user signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, full_name, avatar_url)
  VALUES (NEW.id, NEW.raw_user_meta_data->>'full_name', NEW.raw_user_meta_data->>'avatar_url');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to call handle_new_user when a new user signs up
CREATE OR REPLACE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();
