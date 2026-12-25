$ErrorActionPreference = 'Stop'

$code = @"
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Drawing.Text;

public class ExtramurosMapGen
{
    static uint Hash(int x, int y, int seed)
    {
        uint h = (uint)(x * 374761393 + y * 668265263 + seed * 1442695041);
        h = (h ^ (h >> 13)) * 1274126177u;
        return h ^ (h >> 16);
    }

    static double ValNoise(double x, double y, int seed)
    {
        int ix = (int)Math.Floor(x);
        int iy = (int)Math.Floor(y);
        double fx = x - ix;
        double fy = y - iy;
        double ux = fx * fx * (3 - 2 * fx);
        double uy = fy * fy * (3 - 2 * fy);
        double a = (Hash(ix, iy, seed) & 0xFFFF) / 65535.0;
        double b = (Hash(ix + 1, iy, seed) & 0xFFFF) / 65535.0;
        double c = (Hash(ix, iy + 1, seed) & 0xFFFF) / 65535.0;
        double d = (Hash(ix + 1, iy + 1, seed) & 0xFFFF) / 65535.0;
        return a + (b - a) * ux + (c - a) * uy + (a - b - c + d) * ux * uy;
    }

    static double Fbm(double x, double y, int seed, int octaves)
    {
        double v = 0, amp = 0.5, freq = 1.0, norm = 0;
        for (int i = 0; i < octaves; i++)
        {
            v += ValNoise(x * freq, y * freq, seed + i * 31) * amp;
            norm += amp;
            amp *= 0.5;
            freq *= 2.04;
        }
        return v / norm;
    }

    static double Clamp(double v, double lo, double hi) { return v < lo ? lo : (v > hi ? hi : v); }
    static int ClampI(double v) { return (int)Clamp(Math.Round(v), 0, 255); }

    static Color LerpCol(Color a, Color b, double t)
    {
        t = Clamp(t, 0, 1);
        return Color.FromArgb(
            ClampI(a.R + (b.R - a.R) * t),
            ClampI(a.G + (b.G - a.G) * t),
            ClampI(a.B + (b.B - a.B) * t));
    }

    static bool IsWaterColor(Color c)
    {
        // Reject BOTH deep ocean navy AND bright cyan/turquoise coastal halo around islands
        if (c.B > c.R + 14 && c.B > c.G - 10) return true;
        if (c.B > c.R + 10 && c.B < 128 && c.R < 64 && c.G < 96) return true;
        return false;
    }

    static bool IsEarthKeepBox(int x, int y)
    {
        // Clean full Earth + hurricane ring centered at (220, 438), rx=214, ry=150
        double dx = (x - 220.0) / 214.0;
        double dy = (y - 438.0) / 150.0;
        return (dx * dx + dy * dy) <= 1.0;
    }

    static double EarthEdgeAlpha(int x, int y)
    {
        double dx = (x - 220.0) / 214.0;
        double dy = (y - 438.0) / 150.0;
        double d = Math.Sqrt(dx * dx + dy * dy);
        if (d <= 0.86) return 1.0;
        if (d >= 1.0) return 0.0;
        return (1.0 - d) / 0.14;
    }

    static bool IsHurricaneExclusionZone(int x, int y)
    {
        // Prevents ANY stray outer hurricane cloud wisp from ever turning into fake green/brown islands!
        return (x < 444 && y > 245 && y < 605);
    }

    static Color PaletteBiome(int islId, double elev, double moist, double micro, double temp, Color orig)
    {
        if (islId == 1) // Isla I - Umbral
        {
            bool isMenta = (orig.G > orig.R + 14 && orig.B > orig.R + 8 && orig.G > 118);
            if (isMenta)
            {
                Color c1 = Color.FromArgb(62, 134, 128);
                Color c2 = Color.FromArgb(118, 186, 168);
                Color c3 = Color.FromArgb(174, 212, 194);
                return moist > 0.55 ? LerpCol(c1, c2, micro) : LerpCol(c2, c3, elev);
            }
            if (elev > 0.78) return LerpCol(Color.FromArgb(105, 96, 88), Color.FromArgb(172, 166, 156), micro);
            if (elev > 0.62) return LerpCol(Color.FromArgb(132, 102, 82), Color.FromArgb(166, 124, 96), moist);
            if (moist < 0.30) return LerpCol(Color.FromArgb(176, 150, 96), Color.FromArgb(198, 174, 118), micro);
            if (moist < 0.48) return LerpCol(Color.FromArgb(124, 138, 78), Color.FromArgb(162, 148, 86), temp);
            if (moist < 0.66) return LerpCol(Color.FromArgb(62, 108, 58), Color.FromArgb(92, 134, 68), micro);
            if (moist < 0.80) return LerpCol(Color.FromArgb(36, 78, 46), Color.FromArgb(56, 104, 58), micro);
            return LerpCol(Color.FromArgb(38, 92, 84), Color.FromArgb(64, 122, 106), micro);
        }
        if (islId == 2) // Isla II - El Purgatorio
        {
            if (elev > 0.76) return LerpCol(Color.FromArgb(134, 78, 76), Color.FromArgb(196, 134, 122), micro);
            if (moist < 0.38) return LerpCol(Color.FromArgb(182, 128, 106), Color.FromArgb(208, 158, 134), temp);
            if (moist < 0.65) return LerpCol(Color.FromArgb(148, 92, 84), Color.FromArgb(174, 114, 98), micro);
            return LerpCol(Color.FromArgb(94, 72, 74), Color.FromArgb(132, 92, 88), micro);
        }
        if (islId == 3) // Isla III - Tierras Primordiales (Voynich + Cuenca Resonante)
        {
            bool isBlue = (orig.B > orig.R + 40 && orig.B > 125);
            if (isBlue)
            {
                Color c1 = Color.FromArgb(32, 96, 168);
                Color c2 = Color.FromArgb(74, 158, 224);
                Color c3 = Color.FromArgb(164, 220, 246);
                return LerpCol(c1, LerpCol(c2, c3, micro), elev);
            }
            if (elev > 0.76) return LerpCol(Color.FromArgb(118, 112, 82), Color.FromArgb(176, 164, 116), micro);
            if (moist < 0.32) return LerpCol(Color.FromArgb(174, 158, 86), Color.FromArgb(196, 174, 102), micro);
            if (moist < 0.54) return LerpCol(Color.FromArgb(116, 132, 68), Color.FromArgb(152, 146, 78), temp);
            if (moist < 0.74) return LerpCol(Color.FromArgb(58, 106, 68), Color.FromArgb(88, 134, 86), micro);
            return LerpCol(Color.FromArgb(42, 108, 114), Color.FromArgb(78, 148, 144), micro);
        }
        // Isla IV - Bastion Silente
        if (elev > 0.72) return LerpCol(Color.FromArgb(54, 46, 64), Color.FromArgb(108, 88, 128), micro);
        if (moist < 0.38) return LerpCol(Color.FromArgb(78, 56, 72), Color.FromArgb(124, 84, 102), temp);
        if (moist < 0.68) return LerpCol(Color.FromArgb(82, 58, 112), Color.FromArgb(126, 86, 164), micro);
        return LerpCol(Color.FromArgb(44, 34, 58), Color.FromArgb(76, 56, 98), micro);
    }

    static double ExploredFactor(double x, double y)
    {
        double[][] zones = new double[][] {
            new double[] { 536, 272, 34, 32, 15 },   // Corredor Sur Isla I (Puerto Raiz -> Fuerte -> Dacorpa)
            new double[] { 408, 185, 30, 24, 16 },   // Referencia parcial Menta Basin
            new double[] { 968, 456, 50, 50, 24 }    // Referencia futura Cuenca Resonante (Voynich)
        };
        double best = 0;
        foreach (var z in zones)
        {
            double dx = (x - z[0]) / z[2];
            double dy = (y - z[1]) / z[3];
            double d = Math.Sqrt(dx * dx + dy * dy);
            double edge = z[4] / Math.Min(z[2], z[3]);
            double f = Clamp(1.0 - (d - (1.0 - edge)) / (edge * 1.4), 0.0, 1.0);
            if (f > best) best = f;
        }
        return best;
    }

    public static void Generate(string basePath, string outPath)
    {
        Bitmap src = new Bitmap(basePath);
        int W = src.Width;   // 1200
        int H = src.Height;  // 896
        int S = 2;           // 2400x1792 output
        int OW = W * S, OH = H * S;

        // 1) Raw land candidate mask (strictly excludes hurricane zone & cyan coastal glow!)
        bool[,] rawLand = new bool[W, H];
        double[,] lum = new double[W, H];
        for (int y = 0; y < H; y++)
            for (int x = 0; x < W; x++)
            {
                Color c = src.GetPixel(x, y);
                lum[x, y] = (0.299 * c.R + 0.587 * c.G + 0.114 * c.B) / 255.0;
                if (IsHurricaneExclusionZone(x, y)) { rawLand[x, y] = false; continue; }
                rawLand[x, y] = !IsWaterColor(c);
            }

        // 2) Flood-fill OPEN OCEAN from canvas borders so enclosed lakes (Cuenca Resonante!) STAY land/basin
        bool[,] isOpenSea = new bool[W, H];
        Queue<int> q = new Queue<int>();
        for (int x = 0; x < W; x++) {
            if (!rawLand[x, 0]) { isOpenSea[x, 0] = true; q.Enqueue(x); }
            if (!rawLand[x, H - 1]) { isOpenSea[x, H - 1] = true; q.Enqueue((H - 1) * W + x); }
        }
        for (int y = 0; y < H; y++) {
            if (!rawLand[0, y] && !isOpenSea[0, y]) { isOpenSea[0, y] = true; q.Enqueue(y * W); }
            if (!rawLand[W - 1, y] && !isOpenSea[W - 1, y]) { isOpenSea[W - 1, y] = true; q.Enqueue(y * W + (W - 1)); }
        }
        int[] dxs = { 1, -1, 0, 0 };
        int[] dys = { 0, 0, 1, -1 };
        while (q.Count > 0)
        {
            int idx = q.Dequeue();
            int cx = idx % W, cy = idx / W;
            for (int k = 0; k < 4; k++)
            {
                int nx = cx + dxs[k], ny = cy + dys[k];
                if (nx >= 0 && nx < W && ny >= 0 && ny < H && !isOpenSea[nx, ny] && !rawLand[nx, ny])
                {
                    isOpenSea[nx, ny] = true;
                    q.Enqueue(ny * W + nx);
                }
            }
        }

        // 3) Connected-component labeling on real land (!isOpenSea): DELETE ALL tiny stray ocean text/speckles (< 1500 px)!
        //    Assign exact island ID (1,2,3,4) per connected component — ZERO horizontal stripe bleed!!
        int[,] comp = new int[W, H];
        int[,] islMap = new int[W, H];
        int cid = 0;
        List<int> sizes = new List<int> { 0 };
        List<double> sumX = new List<double> { 0 };
        List<double> sumY = new List<double> { 0 };
        for (int y = 0; y < H; y++)
            for (int x = 0; x < W; x++)
            {
                if (isOpenSea[x, y] || comp[x, y] != 0) continue;
                cid++;
                int cnt = 0; double sx = 0, sy = 0;
                Queue<int> cq = new Queue<int>();
                comp[x, y] = cid; cq.Enqueue(y * W + x);
                while (cq.Count > 0)
                {
                    int idx = cq.Dequeue();
                    int cx = idx % W, cy = idx / W;
                    cnt++; sx += cx; sy += cy;
                    for (int k = 0; k < 4; k++)
                    {
                        int nx = cx + dxs[k], ny = cy + dys[k];
                        if (nx >= 0 && nx < W && ny >= 0 && ny < H && !isOpenSea[nx, ny] && comp[nx, ny] == 0)
                        {
                            comp[nx, ny] = cid;
                            cq.Enqueue(ny * W + nx);
                        }
                    }
                }
                sizes.Add(cnt);
                sumX.Add(sx / cnt);
                sumY.Add(sy / cnt);
            }

        bool[,] land = new bool[W, H];
        int[] compToIsl = new int[cid + 1];
        for (int i = 1; i <= cid; i++)
        {
            if (sizes[i] < 1500) { compToIsl[i] = 0; continue; } // Delete ALL text/clouds/garbage blobs!
            double mx = sumX[i], my = sumY[i];
            if (my > 650) compToIsl[i] = 4;            // Isla IV (bottom)
            else if (mx < 600 && my < 320) compToIsl[i] = 1; // Isla I (NW)
            else if (mx < 835 && my < 395) compToIsl[i] = 2; // Isla II (center)
            else compToIsl[i] = 3;                           // Isla III (east)
        }
        for (int y = 0; y < H; y++)
            for (int x = 0; x < W; x++)
            {
                int id = compToIsl[comp[x, y]];
                islMap[x, y] = id;
                land[x, y] = (id > 0);
            }

        // Fallback check: report exact pin land status in stdout
        int[][] checkPins = new int[][] {
            new int[] { 536, 282 }, // Puerto Raiz
            new int[] { 541, 274 }, // El Fuerte
            new int[] { 535, 268 }, // Dacorpa
            new int[] { 408, 185 }, // Menta Basin
            new int[] { 968, 456 }  // Cuenca Resonante
        };
        string[] pinNames = { "Puerto Raiz", "El Fuerte", "Dacorpa", "Menta Basin", "Cuenca Resonante" };
        for (int i = 0; i < checkPins.Length; i++)
            Console.WriteLine("Pin " + pinNames[i] + " (" + checkPins[i][0] + "," + checkPins[i][1] + ") onLand=" + land[checkPins[i][0], checkPins[i][1]] + " isl=" + islMap[checkPins[i][0], checkPins[i][1]]);

        // 4) Smooth luminance proxy
        double[,] smoothLum = new double[W, H];
        for (int y = 0; y < H; y++)
            for (int x = 0; x < W; x++)
            {
                double sum = 0; int cnt = 0;
                for (int dy = -4; dy <= 4; dy += 2)
                    for (int dx = -4; dx <= 4; dx += 2)
                    {
                        int nx = x + dx, ny = y + dy;
                        if (nx >= 0 && nx < W && ny >= 0 && ny < H) { sum += lum[nx, ny]; cnt++; }
                    }
                smoothLum[x, y] = sum / cnt;
            }
        lum = smoothLum;

        // 5) Paint clean procedural biome + smooth turquoise shallow shelf + Horizonte Oscuro hatching
        Bitmap canvasBase = new Bitmap(W, H, PixelFormat.Format32bppArgb);
        for (int y = 0; y < H; y++)
            for (int x = 0; x < W; x++)
            {
                Color orig = src.GetPixel(x, y);
                double depth = Fbm(x * 0.015, y * 0.015, 7, 3);
                Color oc = LerpCol(Color.FromArgb(10, 26, 46), Color.FromArgb(16, 40, 68), depth * 0.75);
                if (x % 98 == 0 || y % 98 == 0) oc = LerpCol(oc, Color.FromArgb(65, 92, 122), 0.14);

                if (IsEarthKeepBox(x, y))
                {
                    canvasBase.SetPixel(x, y, LerpCol(oc, orig, EarthEdgeAlpha(x, y)));
                    continue;
                }

                if (!land[x, y])
                {
                    // Soft shallow shelf strictly around real island coastlines (radius 5 px)
                    int minDist2 = 99;
                    for (int dy = -5; dy <= 5; dy++)
                        for (int dx = -5; dx <= 5; dx++)
                        {
                            int nx = x + dx, ny = y + dy;
                            if (nx >= 0 && nx < W && ny >= 0 && ny < H && land[nx, ny])
                            {
                                int d2 = dx * dx + dy * dy;
                                if (d2 < minDist2) minDist2 = d2;
                            }
                        }
                    if (minDist2 <= 25)
                    {
                        double t = 1.0 - (Math.Sqrt(minDist2) / 5.2);
                        oc = LerpCol(oc, Color.FromArgb(32, 92, 118), t * 0.62);
                    }
                    canvasBase.SetPixel(x, y, oc);
                    continue;
                }

                int islId = islMap[x, y];
                double nElev = Fbm(x * 0.038, y * 0.038, 101, 4);
                double nMoist = Fbm(x * 0.031 + 17.3, y * 0.031 - 9.1, 211, 4);
                double nMicro = Fbm(x * 0.095 - 4.7, y * 0.095 + 12.8, 307, 3);
                double nTemp = Fbm(x * 0.022 + 5.2, y * 0.022 + 3.1, 419, 3);

                double elev = Clamp(lum[x, y] * 0.24 + nElev * 0.76, 0, 1);
                double moist = Clamp(nMoist * 0.80 + (1.0 - lum[x, y]) * 0.20, 0, 1);
                double nhx = Fbm((x + 2) * 0.038, y * 0.038, 101, 4) - Fbm((x - 2) * 0.038, y * 0.038, 101, 4);
                double nhy = Fbm(x * 0.038, (y + 2) * 0.038, 101, 4) - Fbm(x * 0.038, (y - 2) * 0.038, 101, 4);
                double shade = Clamp(0.95 - (nhx + nhy) * 2.1 + (nMicro - 0.5) * 0.18, 0.66, 1.24);

                Color bio = PaletteBiome(islId, elev, moist, nMicro, nTemp, orig);
                bio = Color.FromArgb(ClampI(bio.R * shade), ClampI(bio.G * shade), ClampI(bio.B * shade));

                // Clean crisp dark coastline rim
                bool isCoast = (x > 0 && !land[x - 1, y]) || (x < W - 1 && !land[x + 1, y]) ||
                               (y > 0 && !land[x, y - 1]) || (y < H - 1 && !land[x, y + 1]);
                if (isCoast) bio = LerpCol(bio, Color.FromArgb(18, 24, 28), 0.58);

                double exp = ExploredFactor(x, y);
                if (exp < 1.0)
                {
                    double darkAmt = 1.0 - exp;
                    bio = LerpCol(bio, Color.FromArgb(22, 26, 34), darkAmt * 0.62);
                    if (((x + y) % 7 == 0) || (darkAmt > 0.65 && ((x - y) + 4000) % 11 == 0))
                        bio = LerpCol(bio, Color.FromArgb(12, 15, 22), darkAmt * 0.36);
                    if (exp > 0.08 && exp < 0.24 && (x + y) % 3 == 0)
                        bio = LerpCol(bio, Color.FromArgb(205, 178, 126), 0.45);
                }

                canvasBase.SetPixel(x, y, bio);
            }

        // 6) Upscale to 2400x1792 and draw crisp vector annotations
        Bitmap outBmp = new Bitmap(OW, OH, PixelFormat.Format32bppArgb);
        using (Graphics g = Graphics.FromImage(outBmp))
        {
            g.InterpolationMode = InterpolationMode.HighQualityBicubic;
            g.SmoothingMode = SmoothingMode.AntiAlias;
            g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
            g.DrawImage(canvasBase, 0, 0, OW, OH);

            // Clean title block
            Font fTitle = new Font("Georgia", 30, FontStyle.Bold);
            Font fSub = new Font("Segoe UI", 14.5f, FontStyle.Regular);
            Font fLbl = new Font("Segoe UI", 16, FontStyle.Bold);
            Font fLblSm = new Font("Segoe UI", 13, FontStyle.Regular);
            Font fIsl = new Font("Georgia", 20, FontStyle.Bold);

            using (SolidBrush card = new SolidBrush(Color.FromArgb(210, 10, 18, 28)))
            using (Pen border = new Pen(Color.FromArgb(190, 184, 152, 98), 2))
            {
                g.FillRectangle(card, 32, 26, 860, 108);
                g.DrawRectangle(border, 32, 26, 860, 108);
            }
            g.DrawString("EXTRAMUROS · ATLAS DE BIOMAS", fTitle, new SolidBrush(Color.FromArgb(238, 214, 162)), 54, 38);
            g.DrawString("Escala real: 1 Archipiélago = 12.742 km (Tierra) · Sombreado = Horizonte Oscuro", fSub, new SolidBrush(Color.FromArgb(192, 206, 222)), 56, 90);

            // Clean Archipielago caption below Antarctica
            StringFormat sfC = new StringFormat { Alignment = StringAlignment.Center };
            g.DrawString("EL ARCHIPIÉLAGO", new Font("Georgia", 24, FontStyle.Bold), new SolidBrush(Color.FromArgb(238, 224, 192)), 220 * S, 602 * S, sfC);
            g.DrawString("Tierra real · 12.742 km de diámetro", new Font("Segoe UI", 15, FontStyle.Regular), new SolidBrush(Color.FromArgb(182, 202, 222)), 220 * S, 634 * S, sfC);

            // Island labels
            DrawTag(g, "ISLA I · UMBRAL", "Corredor Sur explorado", 525 * S, 92 * S, fIsl, fLblSm, Color.FromArgb(236, 214, 162));
            DrawTag(g, "ISLA II · EL PURGATORIO", "Horizonte Oscuro", 765 * S, 315 * S, fIsl, fLblSm, Color.FromArgb(218, 168, 156));
            DrawTag(g, "ISLA III · PRIMORDIALES", "Paleoflora Voynich · Libro 2", 955 * S, 625 * S, fIsl, fLblSm, Color.FromArgb(156, 212, 240));
            DrawTag(g, "ISLA IV · BASTIÓN SILENTE", "Horizonte Oscuro", 425 * S, 760 * S, fIsl, fLblSm, Color.FromArgb(194, 168, 226));

            // Mini route lines right inside global explored circle (matches zoomed inset EXACTLY!)
            using (Pen grB = new Pen(Color.FromArgb(230, 127, 184, 232), 2.5f))
            using (Pen grW = new Pen(Color.FromArgb(230, 240, 195, 110), 2.5f) { DashStyle = DashStyle.Dash })
            {
                g.DrawLine(grB, 536 * S, 282 * S, 541 * S, 274 * S);
                g.DrawLine(grW, 541 * S, 274 * S, 535 * S, 268 * S);
            }

            // Global Pins (verified ON SOLID LAND!)
            DrawPin(g, 536 * S, 282 * S, "Puerto Raíz", Color.FromArgb(232, 100, 82), fLbl, 18, 4);
            DrawPin(g, 541 * S, 274 * S, "El Fuerte", Color.FromArgb(127, 184, 232), fLblSm, 16, -8);
            DrawPin(g, 535 * S, 268 * S, "Dacorpa (~890 km)", Color.FromArgb(240, 195, 110), fLbl, -182, -26);
            DrawPin(g, 408 * S, 185 * S, "Menta Basin", Color.FromArgb(125, 212, 184), fLblSm, -108, -24);
            DrawPin(g, 968 * S, 456 * S, "Cuenca Resonante", Color.FromArgb(116, 198, 248), fLbl, -105, -16);

            // Connector to Inset Panel
            int ix = 1650, iy = 1230, iw = 708, ih = 515;
            using (Pen conn = new Pen(Color.FromArgb(165, 226, 192, 118), 2.5f) { DashStyle = DashStyle.Dash })
            {
                g.DrawRectangle(conn, 502 * S, 246 * S, 70 * S, 58 * S);
                g.DrawLine(conn, 572 * S, 304 * S, ix, iy + ih);
                g.DrawLine(conn, 572 * S, 246 * S, ix, iy);
            }

            DrawCorridorInset(g, ix, iy, iw, ih);
            DrawScaleBar(g, 56, OH - 88, 250 * S);

            // Legend
            using (SolidBrush legBg = new SolidBrush(Color.FromArgb(210, 10, 18, 28)))
            using (Pen legBd = new Pen(Color.FromArgb(165, 174, 146, 94), 1.5f))
            {
                g.FillRectangle(legBg, 38, OH - 242, 420, 96);
                g.DrawRectangle(legBd, 38, OH - 242, 420, 96);
            }
            g.FillRectangle(new SolidBrush(Color.FromArgb(52, 104, 62)), 58, OH - 220, 26, 18);
            g.DrawString("Micro-biomas cartografiados", fLblSm, Brushes.Gainsboro, 96, OH - 222);
            using (HatchBrush hb = new HatchBrush(HatchStyle.ForwardDiagonal, Color.FromArgb(16, 20, 28), Color.FromArgb(46, 52, 64)))
                g.FillRectangle(hb, 58, OH - 186, 26, 18);
            g.DrawString("Horizonte Oscuro (terra incognita)", fLblSm, Brushes.Gainsboro, 96, OH - 188);
        }

        outBmp.Save(outPath, ImageFormat.Png);
        src.Dispose();
        canvasBase.Dispose();
        outBmp.Dispose();
    }

    static void DrawTag(Graphics g, string title, string sub, int x, int y, Font ft, Font fs, Color col)
    {
        StringFormat sf = new StringFormat { Alignment = StringAlignment.Center };
        g.DrawString(title, ft, new SolidBrush(Color.FromArgb(210, 0, 0, 0)), x + 2, y + 2, sf);
        g.DrawString(title, ft, new SolidBrush(col), x, y, sf);
        g.DrawString(sub, fs, new SolidBrush(Color.FromArgb(200, 0, 0, 0)), x + 1, y + 29, sf);
        g.DrawString(sub, fs, new SolidBrush(Color.FromArgb(215, 226, 234)), x, y + 28, sf);
    }

    static void DrawPin(Graphics g, int x, int y, string label, Color col, Font f, int ox, int oy)
    {
        g.FillEllipse(new SolidBrush(Color.FromArgb(220, 0, 0, 0)), x - 7, y - 7, 14, 14);
        g.FillEllipse(new SolidBrush(col), x - 5, y - 5, 10, 10);
        g.DrawEllipse(new Pen(Color.White, 1.5f), x - 5, y - 5, 10, 10);
        g.DrawString(label, f, new SolidBrush(Color.FromArgb(235, 8, 12, 18)), x + ox + 2, y + oy + 2);
        g.DrawString(label, f, new SolidBrush(Color.WhiteSmoke), x + ox, y + oy);
    }

    static void DrawScaleBar(Graphics g, int x, int y, int fullWidthPx)
    {
        int w2000 = (int)Math.Round(fullWidthPx * (2000.0 / 12742.0));
        int w5000 = (int)Math.Round(fullWidthPx * (5000.0 / 12742.0));
        using (SolidBrush bg = new SolidBrush(Color.FromArgb(210, 10, 18, 28)))
        using (Pen bd = new Pen(Color.FromArgb(170, 184, 152, 98), 1.5f))
        {
            g.FillRectangle(bg, x - 18, y - 34, fullWidthPx + 42, 82);
            g.DrawRectangle(bd, x - 18, y - 34, fullWidthPx + 42, 82);
        }
        g.DrawString("ESCALA CALIBRADA (1 Archipiélago = 12.742 km)", new Font("Segoe UI", 12, FontStyle.Bold), new SolidBrush(Color.FromArgb(230, 206, 152)), x, y - 24);
        g.FillRectangle(Brushes.Gainsboro, x, y + 6, w2000, 10);
        g.FillRectangle(new SolidBrush(Color.FromArgb(72, 88, 106)), x + w2000, y + 6, w5000 - w2000, 10);
        g.FillRectangle(Brushes.Gainsboro, x + w5000, y + 6, fullWidthPx - w5000, 10);
        g.DrawRectangle(Pens.WhiteSmoke, x, y + 6, fullWidthPx, 10);
        Font fS = new Font("Segoe UI", 11);
        g.DrawString("0", fS, Brushes.Gainsboro, x - 3, y + 20);
        g.DrawString("2.000 km", fS, Brushes.Gainsboro, x + w2000 - 24, y + 20);
        g.DrawString("5.000 km", fS, Brushes.Gainsboro, x + w5000 - 24, y + 20);
        g.DrawString("12.742 km", fS, Brushes.Gainsboro, x + fullWidthPx - 58, y + 20);
    }

    static void DrawCorridorInset(Graphics g, int px, int py, int pw, int ph)
    {
        using (SolidBrush bg = new SolidBrush(Color.FromArgb(245, 14, 24, 34)))
        using (Pen bd = new Pen(Color.FromArgb(230, 224, 188, 114), 3))
        {
            g.FillRectangle(bg, px, py, pw, ph);
            g.DrawRectangle(bd, px, py, pw, ph);
        }

        int mx = px + 24, my = py + 70, mw = pw - 48, mh = ph - 110;
        Bitmap sub = new Bitmap(mw, mh, PixelFormat.Format32bppArgb);
        for (int y = 0; y < mh; y++)
        {
            double ykm = 880.0 - (y / (double)mh) * 990.0;
            for (int x = 0; x < mw; x++)
            {
                double xkm = -260.0 + (x / (double)mw) * 640.0;
                double n1 = Fbm(xkm * 0.012, ykm * 0.012, 701, 4);
                double n2 = Fbm(xkm * 0.036 + 9.2, ykm * 0.036 - 3.1, 809, 3);
                double n3 = Fbm(xkm * 0.08 + 2.4, ykm * 0.08 + 6.7, 919, 3);
                double coastY = -20 + Math.Sin(xkm * 0.014) * 18 + Math.Pow(Math.Max(0, xkm + 15) / 210.0, 2) * 32 + (n1 - 0.5) * 28;
                if (ykm < coastY)
                {
                    sub.SetPixel(x, y, LerpCol(Color.FromArgb(14, 38, 64), Color.FromArgb(28, 78, 108), Clamp((ykm - coastY + 80) / 80.0, 0, 1)));
                    continue;
                }
                double wy = ykm + (n1 - 0.5) * 220.0 + (n2 - 0.5) * 85.0;
                Color cForest = LerpCol(Color.FromArgb(28, 70, 40), Color.FromArgb(54, 102, 56), n2);
                Color cScrub  = LerpCol(Color.FromArgb(62, 104, 58), Color.FromArgb(112, 126, 66), n3);
                Color cPlain  = LerpCol(Color.FromArgb(114, 126, 68), Color.FromArgb(164, 148, 86), n2);
                Color cMenta  = LerpCol(Color.FromArgb(72, 138, 126), Color.FromArgb(124, 184, 166), n2);

                Color col = LerpCol(cForest, cScrub, Clamp((wy - 210.0) / 220.0, 0, 1));
                col = LerpCol(col, cPlain, Clamp((wy - 450.0) / 240.0, 0, 1));
                double mentaBlend = Clamp((wy - 740.0) / 160.0, 0, 1) * Clamp((-xkm + 10.0) / 200.0, 0, 1);
                col = LerpCol(col, cMenta, mentaBlend);

                double distDac = Math.Sqrt(Math.Pow(xkm + 70, 2) + Math.Pow(ykm - 695, 2));
                if (distDac < 66)
                {
                    double t = Clamp(1.0 - (distDac - 38) / 28.0, 0, 1);
                    col = LerpCol(col, LerpCol(Color.FromArgb(164, 140, 84), Color.FromArgb(136, 120, 74), n3), t * 0.85);
                }

                double riverX = -130 + Math.Sin(ykm * 0.012) * 32 + (ykm * 0.04);
                if (ykm > 200 && Math.Abs(xkm - riverX) < 5.0) col = Color.FromArgb(46, 118, 154);
                else
                {
                    double s = 0.88 + n3 * 0.24;
                    col = Color.FromArgb(ClampI(col.R * s), ClampI(col.G * s), ClampI(col.B * s));
                }
                sub.SetPixel(x, y, col);
            }
        }
        g.DrawImage(sub, mx, my, mw, mh);
        sub.Dispose();
        g.DrawRectangle(new Pen(Color.FromArgb(180, 198, 176, 122), 1.5f), mx, my, mw, mh);

        g.DrawString("ZOOM · CORREDOR SUR DE ISLA I (LIBRO 1)", new Font("Georgia", 18, FontStyle.Bold), new SolidBrush(Color.FromArgb(240, 214, 152)), mx, py + 16);
        g.DrawString("Puerto Raíz → Fuerte NE (~485 km, lejos de Mason) → Dacorpa NO (~405 km / ~3 sem.)", new Font("Segoe UI", 11.5f), Brushes.Gainsboro, mx, py + 44);

        Func<double, int> lx = (xk) => mx + (int)Math.Round(((xk + 260.0) / 640.0) * mw);
        Func<double, int> ly = (yk) => my + (int)Math.Round(((880.0 - yk) / 990.0) * mh);

        using (Pen rWalk1 = new Pen(Color.FromArgb(230, 232, 192, 108), 2.5f) { DashStyle = DashStyle.Dot })
        using (Pen rBastion = new Pen(Color.FromArgb(240, 127, 184, 232), 3.2f))
        using (Pen rWalk2 = new Pen(Color.FromArgb(240, 240, 195, 110), 2.8f) { DashStyle = DashStyle.Dash })
        {
            g.DrawLine(rWalk1, lx(-18), ly(46), lx(-12), ly(68));
            g.DrawLine(rWalk1, lx(-12), ly(68), lx(0), ly(0));
            g.DrawLine(rBastion, lx(0), ly(0), lx(235), ly(425));
            g.DrawLine(rWalk2, lx(235), ly(425), lx(-70), ly(695));
        }

        Font fN = new Font("Segoe UI", 13, FontStyle.Bold);
        Font fD = new Font("Segoe UI", 11, FontStyle.Italic);
        DrawPin(g, lx(-18), ly(46), "Brecha de Basalto", Color.FromArgb(217, 119, 87), fD, -148, -6);
        DrawPin(g, lx(-12), ly(68), "Cabaña de Mason", Color.FromArgb(226, 184, 87), fN, -155, -22);
        DrawPin(g, lx(0), ly(0), "Puerto Raíz", Color.FromArgb(232, 100, 82), fN, 14, -4);
        DrawPin(g, lx(235), ly(425), "El Fuerte (Arco II)", Color.FromArgb(127, 184, 232), fN, -162, -16);
        DrawPin(g, lx(-70), ly(695), "Dacorpa (Arco III)", Color.FromArgb(240, 195, 110), fN, 16, -14);

        g.DrawString("~485 km · Bastión Móvil (NE)", fD, new SolidBrush(Color.FromArgb(182, 222, 250)), lx(115) + 12, ly(210));
        g.DrawString("~405 km · ~3 sem. a pie (NO)", fD, new SolidBrush(Color.FromArgb(252, 222, 150)), lx(80), ly(595));
        g.DrawString("~72 km · 4 días", fD, new SolidBrush(Color.FromArgb(240, 210, 140)), lx(-112), ly(30));

        int sw = (int)Math.Round((200.0 / 640.0) * mw);
        g.FillRectangle(Brushes.Gainsboro, mx, py + ph - 26, sw, 6);
        g.DrawString("200 km (escala local del corredor)", new Font("Segoe UI", 10.5f), Brushes.Gainsboro, mx + sw + 10, py + ph - 32);
    }
}
"@

Add-Type -TypeDefinition $code -ReferencedAssemblies System.Drawing
$baseImg = 'c:\Users\sanch\OneDrive\Escritorio\Extramuros\Mapa_Extramuros_Base_Limpia.jpg'
$outImg  = 'c:\Users\sanch\OneDrive\Escritorio\Extramuros\contexto\mapa_extramuros_biomas.png'
[ExtramurosMapGen]::Generate($baseImg, $outImg)
Write-Output "Generated: $outImg"
