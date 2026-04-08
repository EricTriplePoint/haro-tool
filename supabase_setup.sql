-- Run this in your Supabase SQL Editor

create table clients (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  type text,
  description text,
  products text[],
  expertise_topics text[],
  spokesperson_name text,
  spokesperson_title text,
  notes text,
  active boolean default true,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Auto-update updated_at on every row change
create or replace function update_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger clients_updated_at
  before update on clients
  for each row execute function update_updated_at();

-- Seed with current clients from clients.json
insert into clients (name, type, description, products, expertise_topics, spokesperson_name, spokesperson_title, notes) values
('BITKRAFT Ventures', 'Gaming Investment Firm', 'A global investment platform focused on gaming, esports, and interactive media companies', array['Investment Portfolio', 'Gaming & Esports Startups'], array['Gaming industry trends', 'Esports and interactive media investment', 'Future of gaming ecosystems'], 'Executive Leadership', '', 'Strong POV on industry growth, funding environment, and emerging platforms'),
('Blizzard Entertainment', 'Video Game Publisher', 'A major game developer and publisher known for long-running global franchises', array['World of Warcraft', 'Diablo', 'Overwatch'], array['Live service game development', 'Community-driven game design', 'Franchise longevity'], 'Studio Leadership', '', 'Large-scale IP, strong community engagement angles'),
('CCP Games', 'Video Game Developer', 'Developer focused on deep, player-driven virtual worlds', array['EVE Online'], array['Player-driven economies', 'MMO design', 'Persistent online worlds'], 'Studio Leadership', '', 'Strong expertise in virtual economies and sandbox design'),
('Cooler Master', 'Gaming Hardware Brand', 'Global manufacturer of PC components and gaming peripherals', array['PC Cases', 'Cooling Systems', 'Gaming Peripherals'], array['PC hardware innovation', 'Thermal design', 'Custom PC builds'], 'Product Leadership', '', 'Good for PC ecosystem and enthusiast angles'),
('Devsisters', 'Video Game Developer', 'Mobile-first game developer known for character-driven franchises', array['Cookie Run Franchise'], array['Mobile game development', 'Character IP building', 'Global mobile audiences'], 'Studio Leadership', '', 'Strong in mobile and transmedia IP expansion'),
('Dreamhaven', 'Game Development Company', 'A developer and publisher supporting independent studios and new game creation', array['Original Game Projects', 'Partner Studio Titles'], array['Studio building', 'Creative development culture', 'Indie and midcore development'], 'Studio Leadership', '', 'Founded by veteran developers, strong creative leadership angle'),
('ESA Foundation', 'Nonprofit Organization', 'A nonprofit supporting education and career opportunities in the video game industry', array['Scholarship Programs', 'Education Initiatives'], array['Workforce development', 'Diversity in gaming', 'Education pathways into games'], 'Foundation Leadership', '', 'Strong for impact, diversity, and education stories'),
('Owlchemy Labs', 'Game Developer', 'A studio specializing in VR game development and interactive experiences', array['Job Simulator', 'Vacation Simulator'], array['Virtual reality design', 'Immersive interaction', 'Accessible VR experiences'], 'Studio Leadership', '', 'Go-to for VR usability and design conversations'),
('GungHo Online Entertainment', 'Video Game Publisher', 'A publisher and developer known for online and mobile games', array['Puzzle & Dragons'], array['Mobile monetization', 'Online game operations', 'Japanese game publishing'], 'Executive Leadership', '', 'Strong in mobile and APAC market insights'),
('hololive production', 'Virtual Talent Agency', 'A global VTuber agency managing virtual entertainers and digital personalities', array['VTuber Talent Roster', 'Live Performances', 'Digital Content'], array['Virtual entertainment', 'Creator economy', 'Fan community engagement'], 'Agency Leadership', '', 'Strong crossover between gaming, streaming, and fandom culture'),
('IGN Live', 'Live Gaming Event', 'A summer gaming and entertainment event in Los Angeles produced by IGN', array['Live Panels', 'Game Showcases', 'Fan Experiences'], array['Gaming media', 'Fan events', 'Content and audience engagement'], 'Event Leadership', '', 'Great for event, audience, and media angles'),
('Liquid Swords', 'Game Development Studio', 'A game studio focused on building immersive and narrative-driven experiences', array['Original Game Projects'], array['Narrative design', 'AAA development', 'Studio building'], 'Studio Leadership', '', 'Position around high-end development and storytelling'),
('Lyrical Games', 'Game Development Studio', 'An independent studio focused on creative and original game experiences', array['Original Game Projects'], array['Indie development', 'Creative storytelling', 'Emerging studios'], 'Studio Leadership', '', 'Position as emerging or indie voice'),
('Paradox Interactive', 'Video Game Publisher', 'A publisher known for deep strategy and simulation games', array['Crusader Kings', 'Cities: Skylines', 'Europa Universalis'], array['Strategy game design', 'Modding communities', 'Long-tail game support'], 'Publishing Leadership', '', 'Strong for systems-driven design and community longevity'),
('Pearl Abyss', 'Video Game Developer', 'A developer known for high-fidelity online games and global live service titles', array['Black Desert'], array['Live service operations', 'Game engine technology', 'Global publishing'], 'Studio Leadership', '', 'Strong technical and live service expertise'),
('The Pokémon Company', 'Entertainment Company', 'A global brand managing one of the largest multimedia franchises spanning games, media, and merchandise', array['Pokémon Games', 'Trading Card Game', 'Animated Series'], array['Transmedia franchises', 'Global brand management', 'Family and youth gaming'], 'Company Leadership', '', 'Massive mainstream appeal and cross-category reach'),
('Razer', 'Gaming Hardware Brand', 'A global brand producing gaming peripherals, laptops, and software for gamers', array['Gaming Laptops', 'Keyboards', 'Mice'], array['Gaming hardware innovation', 'Esports ecosystems', 'Gamer lifestyle branding'], 'Product Leadership', '', 'Strong for esports, lifestyle, and hardware angles'),
('Riot Games', 'Video Game Developer', 'A global developer and publisher focused on competitive and live service games', array['League of Legends', 'VALORANT'], array['Esports ecosystems', 'Live service design', 'Competitive gaming'], 'Studio Leadership', '', 'Best-in-class esports and live ops storytelling'),
('SNK Corporation', 'Video Game Developer', 'A historic game company known for fighting games and arcade titles', array['The King of Fighters', 'Metal Slug'], array['Fighting game design', 'Arcade heritage', 'Legacy IP revival'], 'Executive Leadership', '', 'Strong nostalgia and legacy IP angle'),
('Trollheim', 'Game Development Studio', 'An independent game studio focused on original game development', array['Original Game Projects'], array['Indie development', 'Creative design', 'Emerging studios'], 'Studio Leadership', '', 'Position as emerging or indie studio');
