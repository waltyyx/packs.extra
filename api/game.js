// Roblox blocks direct browser requests, so this Vercel function fetches for the page.
module.exports = async (req, res) => {
  const id = String(req.query.placeId || "");
  if (!/^[1-9]\d*$/.test(id)) return res.status(400).json({ error: "Bad placeId" });
  const get = async (url) => {
    const r = await fetch(url);
    if (!r.ok) throw new Error(`${r.status} from Roblox`);
    return r.json();
  };
  try {
    const { universeId } = await get(`https://apis.roblox.com/universes/v1/places/${id}/universe`);
    if (!universeId) return res.status(404).json({ error: "Game not found" });
    const [info, icon] = await Promise.all([
      get(`https://games.roblox.com/v1/games?universeIds=${universeId}`),
      get(`https://thumbnails.roblox.com/v1/games/icons?universeIds=${universeId}&size=512x512&format=Png`),
    ]);
    res.setHeader("Cache-Control", "s-maxage=3600, stale-while-revalidate=86400");
    res.status(200).json({ name: info.data[0]?.name, image: icon.data[0]?.imageUrl });
  } catch (e) {
    res.status(502).json({ error: e.message });
  }
};
