.class final Ldev/flexy/controlcenter/Glass;
.super Ljava/lang/Object;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Glass$Slot;,
        Ldev/flexy/controlcenter/Glass$Lite;,
        Ldev/flexy/controlcenter/Glass$Look;,
        Ldev/flexy/controlcenter/Glass$Luma;,
        Ldev/flexy/controlcenter/Glass$GSet;,
        Ldev/flexy/controlcenter/Glass$GProg;,
        Ldev/flexy/controlcenter/Glass$Press;,
        Ldev/flexy/controlcenter/Glass$Spring;,
        Ldev/flexy/controlcenter/Glass$Squish;
    }
.end annotation


# static fields
.field static final AGSL:Ljava/lang/String; = "uniform shader backdrop;\nuniform shader backdropFrom;\nuniform float bdMix;\nuniform float4 bdMap;\nuniform float4 box;\nuniform float3 corner;\nuniform float4 lens;\nuniform float4 colorCtl;\nuniform float zoom;\nlayout(color) uniform half4 tint;\nlayout(color) uniform half4 surface;\nuniform float4 rim;\nuniform float4 light;\nuniform float4 edge;\nuniform float4 shade;\nuniform float2 innerShade;\nuniform float4 press;\nuniform float3 misc;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nuniform float4 under;\nlayout(color) uniform half4 underColor;\nuniform float4 underXf;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdAll(float2 c) {\n    float a = sdRound(c - (box.xy + box.zw) * 0.5, (box.zw - box.xy) * 0.5, corner);\n    if (mrg.x <= 0.0) return a;\n    float b = sdRound(c - (box2.xy + box2.zw) * 0.5, (box2.zw - box2.xy) * 0.5, corner2);\n    float h = sminH(a, b, mrg.x);\n    return mix(b, a, h) - mrg.x * h * (1.0 - h);\n}\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nfloat3 bd(float2 p) {\n    float2 q = p * bdMap.xy + bdMap.zw;\n    float3 c = float3(backdrop.eval(q).rgb);\n    if (bdMix < 1.0) c = mix(float3(backdropFrom.eval(q).rgb), c, bdMix);\n    float4 uc = float4(underColor);\n    if (uc.a > 0.0) {\n        float2 o = underXf.zw + (p - underXf.zw) / underXf.xy;\n        float2 uh = (under.zw - under.xy) * 0.5;\n        float ur = min(uh.x, uh.y);\n        float2 uq = abs(o - (under.xy + under.zw) * 0.5) - (uh - float2(ur));\n        float usd = length(max(uq, 0.0)) + min(max(uq.x, uq.y), 0.0) - ur;\n        float ucov = clamp(0.5 - usd * min(underXf.x, underXf.y), 0.0, 1.0);\n        c = mix(c, uc.rgb / max(colorCtl.w, 0.001), uc.a * ucov);\n    }\n    return c;\n}\nfloat lumW(float3 c) {\n    return dot(c, float3(0.3, 0.59, 0.11));\n}\nfloat3 clipColor(float3 c) {\n    float l = lumW(c);\n    float n = min(c.r, min(c.g, c.b));\n    float x = max(c.r, max(c.g, c.b));\n    float3 r = c;\n    if (n < 0.0) r = l + (r - l) * l / max(l - n, 0.00001);\n    if (x > 1.0) r = l + (r - l) * (1.0 - l) / max(x - l, 0.00001);\n    return r;\n}\nfloat3 hueBlend(float3 dst, float3 src) {\n    float sMax = max(dst.r, max(dst.g, dst.b));\n    float sMin = min(dst.r, min(dst.g, dst.b));\n    float mx = max(src.r, max(src.g, src.b));\n    float mn = min(src.r, min(src.g, src.b));\n    float3 c = mx > mn ? (src - mn) * (sMax - sMin) / (mx - mn) : float3(0.0);\n    return clipColor(c + (lumW(dst) - lumW(c)));\n}\nhalf4 main(float2 coord) {\n    float2 cA = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float2 p = coord - cA;\n    float sd;\n    float2 n;\n    if (mrg.x > 0.0) {\n        float2 cB = (box2.xy + box2.zw) * 0.5;\n        float2 hsB = (box2.zw - box2.xy) * 0.5;\n        float a = sdRound(p, hs, corner);\n        float b = sdRound(coord - cB, hsB, corner2);\n        float h = sminH(a, b, mrg.x);\n        sd = mix(b, a, h) - mrg.x * h * (1.0 - h);\n        float2 gA = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n        float2 gB = gradBox(coord - cB, hsB, min(corner2.x * 1.5, min(hsB.x, hsB.y)));\n        float2 g = mix(gB, gA, h);\n        float gl = length(g);\n        n = gl > 0.0001 ? g / gl : gA;\n        hs = mix(hsB, hs, h);\n        p = coord - mix(cB, cA, h);\n    } else {\n        sd = sdRound(p, hs, corner);\n        n = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n    }\n    float facing = dot(n, light.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (edge.y > 0.0) {\n        float hw = edge.z * 0.5;\n        ringA = edge.y * clamp(1.0 - abs(sd - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - edge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (shade.z > 0.0) {\n        float sig = 0.57735 * shade.x + 0.5;\n        shadowA = shade.z * phi(-sdAll(coord - float2(0.0, shade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA * misc.x);\n    float t = max(-sd, 0.0);\n    float2 sp = coord - p + p / zoom;\n    float3 col;\n    if (t < lens.x && lens.y > 0.0) {\n        float2 dn = n;\n        if (lens.z > 0.0) dn = normalize(n + lens.z * normalize(p + float2(0.0001, 0.0001)));\n        float x = 1.0 - t / lens.x;\n        float d = (1.0 - sqrt(max(1.0 - x * x, 0.0))) * lens.y;\n        float2 rc = sp - d * dn;\n        if (lens.w > 0.0) {\n            float2 dc = -d * dn * (lens.w * (p.x * p.y) / max(hs.x * hs.y, 0.0001));\n            float3 red = bd(rc + dc);\n            float3 orange = bd(rc + dc * (2.0 / 3.0));\n            float3 yellow = bd(rc + dc * (1.0 / 3.0));\n            float3 green = bd(rc);\n            float3 cyan = bd(rc - dc * (1.0 / 3.0));\n            float3 blue = bd(rc - dc * (2.0 / 3.0));\n            float3 purple = bd(rc - dc);\n            col = float3(\n                red.r / 3.5 + orange.r / 3.5 + yellow.r / 3.5 + purple.r / 7.0,\n                orange.g / 7.0 + yellow.g / 3.5 + green.g / 3.5 + cyan.g / 3.5,\n                cyan.b / 3.0 + blue.b / 3.0 + purple.b / 3.0);\n        } else {\n            col = bd(rc);\n        }\n    } else {\n        col = bd(sp);\n    }\n    col *= colorCtl.w;\n    float l = dot(col, float3(0.213, 0.715, 0.072));\n    col = clamp(colorCtl.y * mix(float3(l), col, colorCtl.z) + (0.5 - 0.5 * colorCtl.y + colorCtl.x),\n            0.0, 1.0);\n    float4 tn = float4(tint);\n    if (tn.a > 0.0) {\n        col = mix(col, hueBlend(col, tn.rgb), tn.a);\n        col = mix(col, tn.rgb, 0.75 * tn.a);\n    }\n    float4 sf = float4(surface);\n    col = mix(col, sf.rgb, sf.a);\n    if (shade.w > 0.0) {\n        float sigI = 0.57735 * innerShade.x + 0.5;\n        col *= 1.0 - shade.w * phi(sdAll(coord - float2(0.0, innerShade.y)) / sigI);\n    }\n    float lit = light.z + (1.0 - light.z) * pow(ld, rim.w);\n    float sigR = 0.57735 * rim.y + 0.5;\n    float band = clamp(phi((rim.x - t) / sigR) - phi((-rim.x - t) / sigR), 0.0, 1.0);\n    if (misc.y < 0.5) {\n        col += rim.z * lit * band;\n        col += light.w * lit * (facing >= 0.0 ? 1.0 : misc.z) * exp(-t / max(edge.x, 0.001));\n    } else {\n        col = mix(col, float3(facing > 0.0 ? 1.0 : 0.0), rim.z * pow(ld, rim.w) * band);\n    }\n    if (press.z > 0.0) {\n        float2 f = clamp(press.xy, box.xy, box.zw);\n        float dist = distance(coord, f);\n        col += press.z * (0.08 + 0.15 * (1.0 - smoothstep(press.w * 0.5, press.w, dist)));\n    }\n    col = clamp(col, 0.0, 1.0);\n    float a = cov + outA * (1.0 - cov);\n    return half4(float4(col * cov, a) * misc.x);\n}\n"

.field static final AGSL_ADD:Ljava/lang/String; = "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nlayout(color) uniform half4 ground;\nlayout(color) uniform half4 tint;\nlayout(color) uniform half4 surface;\nuniform float4 rim;\nuniform float4 light;\nuniform float4 edge;\nuniform float4 shade;\nuniform float2 innerShade;\nuniform float4 press;\nuniform float4 misc;\nuniform shader edgeTex;\nuniform float4 edgeMap;\nuniform float4 refr;\nfloat sdAll(float2 c) {\n    float a = sdRound(c - (box.xy + box.zw) * 0.5, (box.zw - box.xy) * 0.5, corner);\n    if (mrg.x <= 0.0) return a;\n    float b = sdRound(c - (box2.xy + box2.zw) * 0.5, (box2.zw - box2.xy) * 0.5, corner2);\n    float h = sminH(a, b, mrg.x);\n    return mix(b, a, h) - mrg.x * h * (1.0 - h);\n}\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nhalf4 main(float2 coord) {\n    float2 cA = (box.xy + box.zw) * 0.5;\n    float2 hs = (box.zw - box.xy) * 0.5;\n    float2 p = coord - cA;\n    float sd;\n    float2 n;\n    if (mrg.x > 0.0) {\n        float2 cB = (box2.xy + box2.zw) * 0.5;\n        float2 hsB = (box2.zw - box2.xy) * 0.5;\n        float a = sdRound(p, hs, corner);\n        float b = sdRound(coord - cB, hsB, corner2);\n        float h = sminH(a, b, mrg.x);\n        sd = mix(b, a, h) - mrg.x * h * (1.0 - h);\n        float2 gA = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n        float2 gB = gradBox(coord - cB, hsB, min(corner2.x * 1.5, min(hsB.x, hsB.y)));\n        float2 g = mix(gB, gA, h);\n        float gl = length(g);\n        n = gl > 0.0001 ? g / gl : gA;\n    } else {\n        sd = sdRound(p, hs, corner);\n        n = gradBox(p, hs, min(corner.x * 1.5, min(hs.x, hs.y)));\n    }\n    float facing = dot(n, light.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (edge.y > 0.0) {\n        float hw = edge.z * 0.5;\n        ringA = edge.y * clamp(1.0 - abs(sd - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - edge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (shade.z > 0.0) {\n        float sig = 0.57735 * shade.x + 0.5;\n        shadowA = shade.z * phi(-sdAll(coord - float2(0.0, shade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA);\n    float t = max(-sd, 0.0);\n    float4 gr = float4(ground);\n    float3 col = gr.rgb * gr.a;\n    float al = gr.a;\n    float4 tn = float4(tint);\n    if (tn.a > 0.0) {\n        float ta = 0.8 * tn.a;\n        col = col * (1.0 - ta) + tn.rgb * ta;\n        al = al * (1.0 - ta) + ta;\n    }\n    float4 sf = float4(surface);\n    col = col * (1.0 - sf.a) + sf.rgb * sf.a;\n    al = al * (1.0 - sf.a) + sf.a;\n    if (shade.w > 0.0) {\n        float sigI = 0.57735 * innerShade.x + 0.5;\n        float sh = shade.w * phi(sdAll(coord - float2(0.0, innerShade.y)) / sigI);\n        col = col * (1.0 - sh);\n        al = al * (1.0 - sh) + sh;\n    }\n    if (misc.w > 0.0 && t < misc.z) {\n        float x = 1.0 - t / misc.z;\n        x = x * x;\n        float lo = 0.7 * misc.w * x * (1.0 - ld);\n        float hi = misc.w * x * ld;\n        col = col * (1.0 - lo);\n        al = al * (1.0 - lo) + lo;\n        col = col * (1.0 - hi) + float3(hi);\n        al = al * (1.0 - hi) + hi;\n    }\n    if (refr.z > 0.0 && mrg.x <= 0.0 && t > 0.0 && t < refr.x) {\n        float rx = 1.0 - t / refr.x;\n        float d = (1.0 - sqrt(max(1.0 - rx * rx, 0.0))) * refr.y;\n        float2 rc = coord - d * n;\n        float3 bent = float3(edgeTex.eval(rc * edgeMap.xy + edgeMap.zw).rgb);\n        float wgt = clamp(refr.z * rx * rx, 0.0, 1.0) * (1.0 - al);\n        col = col + wgt * bent;\n        al = al + wgt;\n    }\n    float lit = light.z + (1.0 - light.z) * pow(ld, rim.w);\n    float sigR = 0.57735 * rim.y + 0.5;\n    float band = clamp(phi((rim.x - t) / sigR) - phi((-rim.x - t) / sigR), 0.0, 1.0);\n    float glow = 0.0;\n    if (misc.x < 0.5) {\n        glow = rim.z * lit * band\n                + light.w * lit * (facing >= 0.0 ? 1.0 : misc.y) * exp(-t / max(edge.x, 0.001));\n    } else {\n        float ra = clamp(rim.z * pow(ld, rim.w) * band, 0.0, 1.0);\n        col = col * (1.0 - ra) + float3(facing > 0.0 ? ra : 0.0);\n        al = al * (1.0 - ra) + ra;\n    }\n    if (press.z > 0.0) {\n        float2 f = clamp(press.xy, box.xy, box.zw);\n        float dist = distance(coord, f);\n        glow += press.z * (0.08 + 0.15 * (1.0 - smoothstep(press.w * 0.5, press.w, dist)));\n    }\n    glow = clamp(glow, 0.0, 1.0);\n    col = col * (1.0 - glow) + float3(glow);\n    al = al * (1.0 - glow) + glow;\n    return half4(float4(col * cov, al * cov + outA * (1.0 - cov)));\n}\n"

.field static final AGSL_ERASE:Ljava/lang/String; = "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nuniform float eraseAmt;\nhalf4 main(float2 coord) {\n    float a = sdRound(coord - (box.xy + box.zw) * 0.5, (box.zw - box.xy) * 0.5, corner);\n    float sd = a;\n    float e = eraseAmt;\n    if (mrg.x > 0.0) {\n        float b = sdRound(coord - (box2.xy + box2.zw) * 0.5, (box2.zw - box2.xy) * 0.5, corner2);\n        float h = sminH(a, b, mrg.x);\n        sd = mix(b, a, h) - mrg.x * h * (1.0 - h);\n    }\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    return half4(0.0, 0.0, 0.0, clamp(e, 0.0, 1.0) * cov);\n}\n"

.field static final AGSL_GROUP:Ljava/lang/String; = "uniform shader backdrop;\nuniform shader backdropFrom;\nuniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\nuniform float4 gSurf[5];\nuniform float4 gTint[5];\nuniform float4 gFx[5];\nuniform float4 gPress[5];\nuniform float4 gMap;\nuniform float4 gLens;\nuniform float4 gColor;\nuniform float4 gRim;\nuniform float4 gLight;\nuniform float4 gEdge;\nuniform float4 gShade;\nuniform float4 gMisc;\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nfloat3 bd(float2 p) {\n    float2 q = p * gMap.xy + gMap.zw;\n    float3 c = float3(backdrop.eval(q).rgb);\n    if (gColor.z < 1.0) c = mix(float3(backdropFrom.eval(q).rgb), c, gColor.z);\n    return c;\n}\nfloat lumW(float3 c) {\n    return dot(c, float3(0.3, 0.59, 0.11));\n}\nfloat3 clipColor(float3 c) {\n    float l = lumW(c);\n    float n = min(c.r, min(c.g, c.b));\n    float x = max(c.r, max(c.g, c.b));\n    float3 r = c;\n    if (n < 0.0) r = l + (r - l) * l / max(l - n, 0.00001);\n    if (x > 1.0) r = l + (r - l) * (1.0 - l) / max(x - l, 0.00001);\n    return r;\n}\nfloat3 hueBlend(float3 dst, float3 src) {\n    float sMax = max(dst.r, max(dst.g, dst.b));\n    float sMin = min(dst.r, min(dst.g, dst.b));\n    float mx = max(src.r, max(src.g, src.b));\n    float mn = min(src.r, min(src.g, src.b));\n    float3 c = mx > mn ? (src - mn) * (sMax - sMin) / (mx - mn) : float3(0.0);\n    return clipColor(c + (lumW(dst) - lumW(c)));\n}\nhalf4 main(float2 coord) {\n    float tau = max(gCtl.y, 0.5);\n    float d = 0.0;\n    float2 g = float2(0.0);\n    float2 cen = float2(0.0);\n    float2 hsz = float2(1.0);\n    float mn = 0.0;\n    float sw = 0.0;\n    float4 surf = float4(0.0);\n    float4 tint = float4(0.0);\n    float4 fx = float4(0.0);\n    float pg = 0.0;\n    float dTop = 1000.0;\n    float4 tSurf = float4(0.0);\n    float4 tTint = float4(0.0);\n    float4 tFx = float4(0.0);\n    float tPg = 0.0;\n    float own = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float2 cb = (b.xy + b.zw) * 0.5;\n            float2 hb = (b.zw - b.xy) * 0.5;\n            float2 q = coord - cb;\n            float di = sdRound(q, hb, s.xyz);\n            float2 gi = gradBox(q, hb, min(s.x * 1.5, min(hb.x, hb.y)));\n            float4 pr = gPress[i];\n            float pgi = 0.0;\n            if (pr.z > 0.0) {\n                float dist = distance(coord, clamp(pr.xy, b.xy, b.zw));\n                pgi = pr.z * (0.08 + 0.15 * (1.0 - smoothstep(pr.w * 0.5, pr.w, dist)));\n            }\n            float4 vi = gSurf[i];\n            float4 ti = gTint[i];\n            float4 fi = gFx[i];\n            if (i == 0) {\n                d = di;\n                g = gi;\n                cen = cb;\n                hsz = hb;\n                mn = di;\n                sw = 1.0;\n                surf = vi;\n                tint = ti;\n                fx = fi;\n                pg = pgi;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n                g = mix(gi, g, h);\n                cen = mix(cb, cen, h);\n                hsz = mix(hb, hsz, h);\n                if (di < mn) {\n                    float f = exp((di - mn) / tau);\n                    sw *= f;\n                    surf *= f;\n                    tint *= f;\n                    fx *= f;\n                    pg *= f;\n                    mn = di;\n                }\n                float wi = exp((mn - di) / tau);\n                sw += wi;\n                surf += vi * wi;\n                tint += ti * wi;\n                fx += fi * wi;\n                pg += pgi * wi;\n            }\n            if (abs(float(i) - gCtl.z) < 0.5) {\n                dTop = di;\n                tSurf = vi;\n                tTint = ti;\n                tFx = fi;\n                tPg = pgi;\n            } else {\n                own = max(own, clamp(1.5 - di, 0.0, 1.0));\n            }\n        }\n    }\n    float inv = 1.0 / max(sw, 0.0001);\n    surf *= inv;\n    tint *= inv;\n    fx *= inv;\n    pg *= inv;\n    bool cover = gCtl.w > 0.5;\n    float ct = gCtl.z > -0.5 ? 1.0 - smoothstep(-tau, tau, dTop) : 0.0;\n    float cov = clamp(0.5 - d, 0.0, 1.0);\n    float msk = 1.0;\n    if (cover) {\n        msk = ct * own;\n        if (msk * cov <= 0.0) return half4(0.0);\n    }\n    float lk = cover ? 1.0 : ct;\n    surf = mix(surf, tSurf, lk);\n    tint = mix(tint, tTint, lk);\n    fx = mix(fx, tFx, lk);\n    pg = mix(pg, tPg, lk);\n    float gl = length(g);\n    float2 n = gl > 0.0001 ? g / gl : float2(0.0);\n    float facing = dot(n, gLight.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (gEdge.y > 0.0) {\n        float hw = gEdge.z * 0.5;\n        ringA = gEdge.y * clamp(1.0 - abs(d - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - gEdge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (gShade.z > 0.0 && !cover) {\n        float sig = 0.57735 * gShade.x + 0.5;\n        shadowA = gShade.z * phi(-sdGroup(coord - float2(0.0, gShade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float op = fx.z;\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA * op);\n    float t = max(-d, 0.0);\n    float2 p = coord - cen;\n    float2 sp = cen + p / max(gLight.w, 0.01);\n    float3 col;\n    if (t < gLens.x && gLens.y > 0.0) {\n        float2 dn = n;\n        if (gLens.z > 0.0) dn = normalize(n + gLens.z * normalize(p + float2(0.0001, 0.0001)));\n        float x = 1.0 - t / gLens.x;\n        float dd = (1.0 - sqrt(max(1.0 - x * x, 0.0))) * gLens.y;\n        float2 rc = sp - dd * dn;\n        if (gLens.w > 0.0) {\n            float2 dc = -dd * dn * (gLens.w * (p.x * p.y) / max(hsz.x * hsz.y, 0.0001));\n            float3 red = bd(rc + dc);\n            float3 orange = bd(rc + dc * (2.0 / 3.0));\n            float3 yellow = bd(rc + dc * (1.0 / 3.0));\n            float3 green = bd(rc);\n            float3 cyan = bd(rc - dc * (1.0 / 3.0));\n            float3 blue = bd(rc - dc * (2.0 / 3.0));\n            float3 purple = bd(rc - dc);\n            col = float3(\n                red.r / 3.5 + orange.r / 3.5 + yellow.r / 3.5 + purple.r / 7.0,\n                orange.g / 7.0 + yellow.g / 3.5 + green.g / 3.5 + cyan.g / 3.5,\n                cyan.b / 3.0 + blue.b / 3.0 + purple.b / 3.0);\n        } else {\n            col = bd(rc);\n        }\n    } else {\n        col = bd(sp);\n    }\n    col *= gColor.w;\n    float l = dot(col, float3(0.213, 0.715, 0.072));\n    col = clamp(gColor.y * mix(float3(l), col, fx.y) + (0.5 - 0.5 * gColor.y + gColor.x),\n            0.0, 1.0);\n    if (tint.a > 0.001) {\n        float3 tc = tint.rgb / tint.a;\n        col = mix(col, hueBlend(col, tc), tint.a);\n        col = mix(col, tc, 0.75 * tint.a);\n    }\n    col = col * (1.0 - surf.a) + surf.rgb;\n    if (gShade.w > 0.0) {\n        float sigI = 0.57735 * gMisc.x + 0.5;\n        col *= 1.0 - gShade.w * phi(sdGroup(coord - float2(0.0, gMisc.y)) / sigI);\n    }\n    float lit = gLight.z + (1.0 - gLight.z) * pow(ld, gRim.w);\n    float sigR = 0.57735 * gRim.y + 0.5;\n    float band = clamp(phi((gRim.x - t) / sigR) - phi((-gRim.x - t) / sigR), 0.0, 1.0);\n    if (gMisc.z < 0.5) {\n        col += gRim.z * lit * band;\n        col += fx.x * lit * (facing >= 0.0 ? 1.0 : gMisc.w) * exp(-t / max(gEdge.x, 0.001));\n    } else {\n        col = mix(col, float3(facing > 0.0 ? 1.0 : 0.0), gRim.z * pow(ld, gRim.w) * band);\n    }\n    col = clamp(col + pg, 0.0, 1.0);\n    if (cover) return half4(float4(col, 1.0) * (cov * msk));\n    float a = cov + outA * (1.0 - cov);\n    return half4(float4(col * cov, a) * op);\n}\n"

.field static final AGSL_GROUP_ADD:Ljava/lang/String; = "uniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\nuniform float4 gVeil[5];\nuniform float4 gTint[5];\nuniform float4 gGround[5];\nuniform float4 gFx[5];\nuniform float4 gPress[5];\nuniform float4 gRim;\nuniform float4 gLight;\nuniform float4 gEdge;\nuniform float4 gShade;\nuniform float4 gMisc;\nfloat2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\nhalf4 main(float2 coord) {\n    float tau = max(gCtl.y, 0.5);\n    float d = 0.0;\n    float2 g = float2(0.0);\n    float mn = 0.0;\n    float sw = 0.0;\n    float4 veil = float4(0.0);\n    float4 tint = float4(0.0);\n    float4 ground = float4(0.0);\n    float4 fx = float4(0.0);\n    float pg = 0.0;\n    float dTop = 1000.0;\n    float4 tVeil = float4(0.0);\n    float4 tTint = float4(0.0);\n    float4 tGround = float4(0.0);\n    float4 tFx = float4(0.0);\n    float tPg = 0.0;\n    float own = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float2 hb = (b.zw - b.xy) * 0.5;\n            float2 q = coord - (b.xy + b.zw) * 0.5;\n            float di = sdRound(q, hb, s.xyz);\n            float2 gi = gradBox(q, hb, min(s.x * 1.5, min(hb.x, hb.y)));\n            float4 pr = gPress[i];\n            float pgi = 0.0;\n            if (pr.z > 0.0) {\n                float dist = distance(coord, clamp(pr.xy, b.xy, b.zw));\n                pgi = pr.z * (0.08 + 0.15 * (1.0 - smoothstep(pr.w * 0.5, pr.w, dist)));\n            }\n            float4 vi = gVeil[i];\n            float4 ti = gTint[i];\n            float4 oi = gGround[i];\n            float4 fi = gFx[i];\n            if (i == 0) {\n                d = di;\n                g = gi;\n                mn = di;\n                sw = 1.0;\n                veil = vi;\n                tint = ti;\n                ground = oi;\n                fx = fi;\n                pg = pgi;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n                g = mix(gi, g, h);\n                if (di < mn) {\n                    float f = exp((di - mn) / tau);\n                    sw *= f;\n                    veil *= f;\n                    tint *= f;\n                    ground *= f;\n                    fx *= f;\n                    pg *= f;\n                    mn = di;\n                }\n                float wi = exp((mn - di) / tau);\n                sw += wi;\n                veil += vi * wi;\n                tint += ti * wi;\n                ground += oi * wi;\n                fx += fi * wi;\n                pg += pgi * wi;\n            }\n            if (abs(float(i) - gCtl.z) < 0.5) {\n                dTop = di;\n                tVeil = vi;\n                tTint = ti;\n                tGround = oi;\n                tFx = fi;\n                tPg = pgi;\n            } else {\n                own = max(own, clamp(1.5 - di, 0.0, 1.0));\n            }\n        }\n    }\n    float inv = 1.0 / max(sw, 0.0001);\n    veil *= inv;\n    tint *= inv;\n    ground *= inv;\n    fx *= inv;\n    pg *= inv;\n    bool cover = gCtl.w > 0.5;\n    float ct = gCtl.z > -0.5 ? 1.0 - smoothstep(-tau, tau, dTop) : 0.0;\n    float cov = clamp(0.5 - d, 0.0, 1.0);\n    float msk = 1.0;\n    if (cover) {\n        msk = ct * own;\n        if (msk * cov <= 0.0) return half4(0.0);\n    }\n    float lk = cover ? 1.0 : ct;\n    veil = mix(veil, tVeil, lk);\n    tint = mix(tint, tTint, lk);\n    ground = mix(ground, tGround, lk);\n    fx = mix(fx, tFx, lk);\n    pg = mix(pg, tPg, lk);\n    float gl = length(g);\n    float2 n = gl > 0.0001 ? g / gl : float2(0.0);\n    float facing = dot(n, gLight.xy);\n    float ld = abs(facing);\n    float ringA = 0.0;\n    if (gEdge.y > 0.0) {\n        float hw = gEdge.z * 0.5;\n        ringA = gEdge.y * clamp(1.0 - abs(d - hw) / (hw + 0.5), 0.0, 1.0) * (1.0 - gEdge.w * ld * ld);\n    }\n    float shadowA = 0.0;\n    if (gShade.z > 0.0 && !cover) {\n        float sig = 0.57735 * gShade.x + 0.5;\n        shadowA = gShade.z * phi(-sdGroup(coord - float2(0.0, gShade.y)) / sig);\n    }\n    float outA = 1.0 - (1.0 - ringA) * (1.0 - shadowA);\n    float op = fx.w;\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, outA * op);\n    float t = max(-d, 0.0);\n    float3 col = ground.rgb;\n    float al = ground.a;\n    float ta = 0.8 * tint.a;\n    col = col * (1.0 - ta) + tint.rgb * 0.8;\n    al = al * (1.0 - ta) + ta;\n    col = col * (1.0 - veil.a) + veil.rgb;\n    al = al * (1.0 - veil.a) + veil.a;\n    if (gShade.w > 0.0) {\n        float sigI = 0.57735 * gMisc.z + 0.5;\n        float sh = gShade.w * phi(sdGroup(coord - float2(0.0, gMisc.w)) / sigI);\n        col = col * (1.0 - sh);\n        al = al * (1.0 - sh) + sh;\n    }\n    if (fx.y > 0.0 && t < fx.z) {\n        float x = 1.0 - t / fx.z;\n        x = x * x;\n        float lo = 0.7 * fx.y * x * (1.0 - ld);\n        float hi = fx.y * x * ld;\n        col = col * (1.0 - lo);\n        al = al * (1.0 - lo) + lo;\n        col = col * (1.0 - hi) + float3(hi);\n        al = al * (1.0 - hi) + hi;\n    }\n    float lit = gLight.z + (1.0 - gLight.z) * pow(ld, gRim.w);\n    float sigR = 0.57735 * gRim.y + 0.5;\n    float band = clamp(phi((gRim.x - t) / sigR) - phi((-gRim.x - t) / sigR), 0.0, 1.0);\n    float glow = 0.0;\n    if (gMisc.x < 0.5) {\n        glow = gRim.z * lit * band\n                + fx.x * lit * (facing >= 0.0 ? 1.0 : gMisc.y) * exp(-t / max(gEdge.x, 0.001));\n    } else {\n        float ra = clamp(gRim.z * pow(ld, gRim.w) * band, 0.0, 1.0);\n        col = col * (1.0 - ra) + float3(facing > 0.0 ? ra : 0.0);\n        al = al * (1.0 - ra) + ra;\n    }\n    glow = clamp(glow + pg, 0.0, 1.0);\n    col = col * (1.0 - glow) + float3(glow);\n    al = al * (1.0 - glow) + glow;\n    if (cover) return half4(float4(col, al) * (cov * msk));\n    float kk = cov * op;\n    return half4(float4(col * kk, al * kk + outA * (1.0 - cov) * op));\n}\n"

.field static final AGSL_GROUP_ERASE:Ljava/lang/String; = "uniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\nuniform float4 gErase[5];\nhalf4 main(float2 coord) {\n    float tau = max(gCtl.y, 0.5);\n    float d = 0.0;\n    float mn = 0.0;\n    float sw = 0.0;\n    float e = 0.0;\n    float dTop = 1000.0;\n    float eTop = 0.0;\n    float own = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(coord - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            float ei = gErase[i].x;\n            if (i == 0) {\n                d = di;\n                mn = di;\n                sw = 1.0;\n                e = ei;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n                if (di < mn) {\n                    float f = exp((di - mn) / tau);\n                    sw *= f;\n                    e *= f;\n                    mn = di;\n                }\n                float wi = exp((mn - di) / tau);\n                sw += wi;\n                e += ei * wi;\n            }\n            if (abs(float(i) - gCtl.z) < 0.5) {\n                dTop = di;\n                eTop = ei;\n            } else {\n                own = max(own, clamp(1.5 - di, 0.0, 1.0));\n            }\n        }\n    }\n    float cov = clamp(0.5 - d, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0);\n    float ct = gCtl.z > -0.5 ? 1.0 - smoothstep(-tau, tau, dTop) : 0.0;\n    if (gCtl.w > 0.5) return half4(0.0, 0.0, 0.0, cov * ct * own);\n    float ea = mix(e / max(sw, 0.0001), eTop, ct);\n    return half4(0.0, 0.0, 0.0, clamp(ea, 0.0, 1.0) * cov);\n}\n"

.field private static final A_BOX:I = 0x0

.field private static final A_BOX2:I = 0x2

.field private static final A_CORNER:I = 0x1

.field private static final A_CORNER2:I = 0x3

.field private static final A_EDGE:I = 0x7

.field private static final A_EDGEMAP:I = 0xc

.field private static final A_INNER:I = 0x9

.field private static final A_LIGHT:I = 0x6

.field private static final A_MERGE:I = 0x4

.field private static final A_MISC:I = 0xb

.field private static final A_NAMES:[Ljava/lang/String;

.field private static final A_PRESS:I = 0xa

.field private static final A_REFR:I = 0xd

.field private static final A_RIM:I = 0x5

.field private static final A_SHADE:I = 0x8

.field static final COVER_ALL:I = 0x2

.field static final COVER_NONE:I = 0x0

.field static final COVER_PANEL:I = 0x1

.field static final EDGE_AMOUNT_PT:F = 7.0f

.field static final EDGE_BAND_PT:F = 2.75f

.field private static final E_AMOUNT:I = 0x5

.field private static final E_BOX:I = 0x0

.field private static final E_BOX2:I = 0x2

.field private static final E_CORNER:I = 0x1

.field private static final E_CORNER2:I = 0x3

.field private static final E_MERGE:I = 0x4

.field private static final E_NAMES:[Ljava/lang/String;

.field private static final GA_EDGE:I = 0xa

.field private static final GA_FX:I = 0x6

.field private static final GA_GROUND:I = 0x5

.field private static final GA_LIGHT:I = 0x9

.field private static final GA_MISC:I = 0xc

.field private static final GA_NAMES:[Ljava/lang/String;

.field private static final GA_PRESS:I = 0x7

.field private static final GA_RIM:I = 0x8

.field private static final GA_SHADE:I = 0xb

.field private static final GA_TINT:I = 0x4

.field private static final GA_VEIL:I = 0x3

.field private static final GC_COLOR:I = 0x9

.field private static final GC_EDGE:I = 0xc

.field private static final GC_FX:I = 0x5

.field private static final GC_LENS:I = 0x8

.field private static final GC_LIGHT:I = 0xb

.field private static final GC_MAP:I = 0x7

.field private static final GC_MISC:I = 0xe

.field private static final GC_NAMES:[Ljava/lang/String;

.field private static final GC_PRESS:I = 0x6

.field private static final GC_RIM:I = 0xa

.field private static final GC_SHADE:I = 0xd

.field private static final GC_SURF:I = 0x3

.field private static final GC_TINT:I = 0x4

.field private static final GE_AMT:I = 0x3

.field private static final GE_NAMES:[Ljava/lang/String;

.field private static final GFN:Ljava/lang/String; = "float2 gradBox(float2 p, float2 hs, float r) {\n    float2 sg = float2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);\n    float2 cc = abs(p) - (hs - float2(r));\n    if (cc.x >= 0.0 || cc.y >= 0.0) {\n        float2 mc = max(cc, 0.0);\n        float l = length(mc);\n        if (l > 0.0) return sg * (mc / l);\n        return cc.x >= 0.0 ? float2(sg.x, 0.0) : float2(0.0, sg.y);\n    }\n    float gx = step(cc.y, cc.x);\n    return sg * float2(gx, 1.0 - gx);\n}\nfloat phi(float x) {\n    return 1.0 / (1.0 + exp(-1.7 * x));\n}\n"

.field static final GROUP_MAX:I = 0x5

.field private static final GROUP_WARM:I = 0x4

.field private static final GSHAPE:Ljava/lang/String; = "uniform float4 gBox[5];\nuniform float4 gShape[5];\nuniform float4 gCtl;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\nfloat sdGroup(float2 c) {\n    float d = 0.0;\n    for (int i = 0; i < 5; i++) {\n        if (float(i) < gCtl.x) {\n            float4 b = gBox[i];\n            float4 s = gShape[i];\n            float di = sdRound(c - (b.xy + b.zw) * 0.5, (b.zw - b.xy) * 0.5, s.xyz);\n            if (i == 0) {\n                d = di;\n            } else {\n                float k = max(s.w, 0.5);\n                float h = sminH(d, di, k);\n                d = mix(di, d, h) - k * h * (1.0 - h);\n            }\n        }\n    }\n    return d;\n}\n"

.field private static final G_ARRAYS:[Ljava/lang/String;

.field private static final G_BOX:I = 0x0

.field private static final G_CTL:I = 0x2

.field private static final G_SHAPE:I = 0x1

.field private static final HUE:Ljava/lang/String; = "float lumW(float3 c) {\n    return dot(c, float3(0.3, 0.59, 0.11));\n}\nfloat3 clipColor(float3 c) {\n    float l = lumW(c);\n    float n = min(c.r, min(c.g, c.b));\n    float x = max(c.r, max(c.g, c.b));\n    float3 r = c;\n    if (n < 0.0) r = l + (r - l) * l / max(l - n, 0.00001);\n    if (x > 1.0) r = l + (r - l) * (1.0 - l) / max(x - l, 0.00001);\n    return r;\n}\nfloat3 hueBlend(float3 dst, float3 src) {\n    float sMax = max(dst.r, max(dst.g, dst.b));\n    float sMin = min(dst.r, min(dst.g, dst.b));\n    float mx = max(src.r, max(src.g, src.b));\n    float mn = min(src.r, min(src.g, src.b));\n    float3 c = mx > mn ? (src - mn) * (sMax - sMin) / (mx - mn) : float3(0.0);\n    return clipColor(c + (lumW(dst) - lumW(c)));\n}\n"

.field static final LUMA_CEIL:F = 0.55f

.field static final LUMA_KNEE:F = 0.35f

.field static final MAX_GROUPS:I = 0x4

.field static final MAX_SLOTS:I = 0x60

.field static final MODE_CAPTURE:I = 0x0

.field static final MODE_LIVE:I = 0x1

.field static final MODE_SOLID:I = 0x2

.field private static final NAMES:[Ljava/lang/String;

.field private static final N_UNIFORMS:I = 0x13

.field private static final SHAPE:Ljava/lang/String; = "uniform float4 box;\nuniform float3 corner;\nuniform float4 box2;\nuniform float3 corner2;\nuniform float4 mrg;\nfloat sdRound(float2 p, float2 hs, float3 cr) {\n    if (cr.z < -0.5) {\n        float2 h = hs;\n        float2 c = abs(p);\n        if (cr.z > -1.5 && h.y > h.x) {\n            h = h.yx;\n            c = c.yx;\n        }\n        float r = cr.z > -1.5 ? h.y : cr.x;\n        float2 q = c - (h - float2(r));\n        float s = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;\n        float u = q.x <= 0.0 ? 1.5707963 - q.x / r : (q.y <= 0.0 ? q.y / r : atan(q.y, q.x));\n        if (cr.z < -1.5) u = 0.7853982 + abs(u - 0.7853982);\n        float z = (u - 1.43905) / (u < 1.43905 ? 0.22127 : 0.17801);\n        return s + 0.016089 * r * exp(-0.5 * z * z);\n    }\n    float2 av = min(float2(cr.y), hs);\n    float a = min(av.x, av.y);\n    float2 q = abs(p) - (hs - av);\n    float2 m = max(q, 0.0);\n    if (av.y - av.x > 0.01 || av.x - av.y > 0.01) {\n        float n = max(cr.z, 2.0);\n        float2 u = max(m / max(av, float2(0.0001)), float2(0.000001));\n        float f = pow(pow(u.x, n) + pow(u.y, n), 1.0 / n);\n        float2 g = float2(pow(u.x, n - 1.0), pow(u.y, n - 1.0)) / max(av, float2(0.0001)) * pow(f, 1.0 - n);\n        if (max(q.x, q.y) > 0.0) return (f - 1.0) / max(length(g), 0.000001);\n        return max(q.x - av.x, q.y - av.y);\n    }\n    float len = length(m);\n    if (cr.z > 2.01) {\n        float2 u = max(m / max(a, 0.0001), float2(0.000001));\n        len = pow(pow(u.x, cr.z) + pow(u.y, cr.z), 1.0 / cr.z) * a;\n    }\n    return len + min(max(q.x, q.y), 0.0) - a;\n}\nfloat sminH(float a, float b, float k) {\n    return clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);\n}\n"

.field private static final U_BDMAP:I = 0x0

.field private static final U_BOX:I = 0x1

.field private static final U_BOX2:I = 0xe

.field private static final U_COLOR:I = 0x4

.field private static final U_CORNER:I = 0x2

.field private static final U_CORNER2:I = 0xf

.field private static final U_EDGE:I = 0x8

.field private static final U_INNER:I = 0xa

.field private static final U_LENS:I = 0x3

.field private static final U_LIGHT:I = 0x7

.field private static final U_MERGE:I = 0x10

.field private static final U_MISC:I = 0xc

.field private static final U_MIX:I = 0xd

.field private static final U_PRESS:I = 0xb

.field private static final U_RIM:I = 0x6

.field private static final U_SHADE:I = 0x9

.field private static final U_UNDER:I = 0x11

.field private static final U_UNDERXF:I = 0x12

.field private static final U_ZOOM:I = 0x5

.field private static grey:Landroid/graphics/Bitmap;


# instance fields
.field backdrop:Landroid/graphics/Bitmap;

.field final backdropOnScreen:Landroid/graphics/RectF;

.field private bdShader:Landroid/graphics/BitmapShader;

.field private bdVersion:I

.field private final capsule:Landroid/graphics/Path;

.field private final cornerA:[F

.field private final cornerB:[F

.field private cover:I

.field private cur:Ldev/flexy/controlcenter/Glass$Slot;

.field private final dst:Landroid/graphics/RectF;

.field private edgeDummy:Landroid/graphics/BitmapShader;

.field private edgeH:I

.field private final edgeOnScreen:Landroid/graphics/RectF;

.field private edgeShader:Landroid/graphics/BitmapShader;

.field private edgeStrength:F

.field private edgeVersion:I

.field private edgeW:I

.field private fromShader:Landroid/graphics/BitmapShader;

.field private groupOk:Z

.field private final groupsCapture:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/Glass$GSet;",
            ">;"
        }
    .end annotation
.end field

.field private final groupsLive:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/Glass$GSet;",
            ">;"
        }
    .end annotation
.end field

.field private final gsBox:[F

.field private final gsColor:[F

.field private final gsErase:[F

.field private final gsEraseOwn:[F

.field private final gsFx:[F

.field private final gsGround:[F

.field private gsKMax:F

.field private gsLook:Ldev/flexy/controlcenter/Glass$Look;

.field private gsMinHalf:F

.field private gsN:I

.field private final gsOpacity:[F

.field private final gsPress:[F

.field private final gsShape:[F

.field private final gsTint:[F

.field private final gsTmp:Landroid/graphics/RectF;

.field private gsTop:I

.field private final gsTopBox:Landroid/graphics/RectF;

.field private final level:Landroid/graphics/Path;

.field lightX:F

.field lightY:F

.field private final lites:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/Glass$Lite;",
            ">;"
        }
    .end annotation
.end field

.field private final loc:[I

.field localScaleX:F

.field localScaleY:F

.field localTx:F

.field localTy:F

.field private luma:Ldev/flexy/controlcenter/Glass$Luma;

.field private lumaFrom:Ldev/flexy/controlcenter/Glass$Luma;

.field private mixT:F

.field mode:I

.field private nativeOk:Z

.field private next:I

.field private nextGroup:I

.field private nextLite:I

.field private pageDim:F

.field private final pagePaint:Landroid/graphics/Paint;

.field pt:F

.field real:Z

.field private final slots:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/Glass$Slot;",
            ">;"
        }
    .end annotation
.end field

.field private uNames:[Ljava/lang/String;

.field private uShader:Landroid/graphics/RuntimeShader;

.field private uV:[F

.field private final under:Landroid/graphics/RectF;

.field private underColor:I

.field private underSx:F

.field private underSy:F

.field viewX:F

.field viewY:F


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1372
    const/16 v0, 0x13

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "bdMap"

    aput-object v1, v0, v3

    const-string v1, "box"

    aput-object v1, v0, v4

    const-string v1, "corner"

    aput-object v1, v0, v5

    const-string v1, "lens"

    aput-object v1, v0, v6

    const-string v1, "colorCtl"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "zoom"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "rim"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "light"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "edge"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "shade"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "innerShade"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "press"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "misc"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "bdMix"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "box2"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "corner2"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "mrg"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "under"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "underXf"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/Glass;->NAMES:[Ljava/lang/String;

    .line 1408
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "box"

    aput-object v1, v0, v3

    const-string v1, "corner"

    aput-object v1, v0, v4

    const-string v1, "box2"

    aput-object v1, v0, v5

    const-string v1, "corner2"

    aput-object v1, v0, v6

    const-string v1, "mrg"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "eraseAmt"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/Glass;->E_NAMES:[Ljava/lang/String;

    .line 1426
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "box"

    aput-object v1, v0, v3

    const-string v1, "corner"

    aput-object v1, v0, v4

    const-string v1, "box2"

    aput-object v1, v0, v5

    const-string v1, "corner2"

    aput-object v1, v0, v6

    const-string v1, "mrg"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "rim"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "light"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "edge"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "shade"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "innerShade"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "press"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "misc"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "edgeMap"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "refr"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/Glass;->A_NAMES:[Ljava/lang/String;

    .line 2154
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "gBox"

    aput-object v1, v0, v3

    const-string v1, "gShape"

    aput-object v1, v0, v4

    const-string v1, "gCtl"

    aput-object v1, v0, v5

    const-string v1, "gErase"

    aput-object v1, v0, v6

    sput-object v0, Ldev/flexy/controlcenter/Glass;->GE_NAMES:[Ljava/lang/String;

    .line 2165
    const/16 v0, 0xd

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "gBox"

    aput-object v1, v0, v3

    const-string v1, "gShape"

    aput-object v1, v0, v4

    const-string v1, "gCtl"

    aput-object v1, v0, v5

    const-string v1, "gVeil"

    aput-object v1, v0, v6

    const-string v1, "gTint"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "gGround"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "gFx"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "gPress"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "gRim"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "gLight"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "gEdge"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "gShade"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "gMisc"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/Glass;->GA_NAMES:[Ljava/lang/String;

    .line 2179
    const/16 v0, 0xf

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "gBox"

    aput-object v1, v0, v3

    const-string v1, "gShape"

    aput-object v1, v0, v4

    const-string v1, "gCtl"

    aput-object v1, v0, v5

    const-string v1, "gSurf"

    aput-object v1, v0, v6

    const-string v1, "gTint"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "gFx"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "gPress"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "gMap"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "gLens"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "gColor"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "gRim"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "gLight"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "gEdge"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "gShade"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "gMisc"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/Glass;->GC_NAMES:[Ljava/lang/String;

    .line 2182
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "gBox"

    aput-object v1, v0, v3

    const-string v1, "gShape"

    aput-object v1, v0, v4

    const-string v1, "gErase"

    aput-object v1, v0, v5

    const-string v1, "gVeil"

    aput-object v1, v0, v6

    const-string v1, "gTint"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "gGround"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "gFx"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "gPress"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "gSurf"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/Glass;->G_ARRAYS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(F)V
    .registers 8

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v1, 0x14

    .line 1541
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1464
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    .line 1466
    iput v3, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    .line 1479
    iput v3, p0, Ldev/flexy/controlcenter/Glass;->cover:I

    .line 1481
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    .line 1488
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->pagePaint:Landroid/graphics/Paint;

    .line 1489
    new-array v0, v5, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->loc:[I

    .line 1490
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->dst:Landroid/graphics/RectF;

    .line 1496
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    .line 1503
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeOnScreen:Landroid/graphics/RectF;

    .line 1518
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    .line 1521
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    .line 1522
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    .line 1525
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->lightX:F

    .line 1526
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->lightY:F

    .line 1527
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->pageDim:F

    .line 1532
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->under:Landroid/graphics/RectF;

    .line 1534
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->underSx:F

    .line 1535
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->underSy:F

    .line 1537
    const/4 v0, 0x3

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    .line 1538
    const/4 v0, 0x3

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    .line 2274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsLive:Ljava/util/ArrayList;

    .line 2275
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsCapture:Ljava/util/ArrayList;

    .line 2278
    iput-boolean v4, p0, Ldev/flexy/controlcenter/Glass;->groupOk:Z

    .line 2280
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    .line 2281
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsShape:[F

    .line 2283
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsColor:[F

    .line 2284
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsTint:[F

    .line 2285
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsGround:[F

    .line 2287
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    .line 2288
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    .line 2289
    new-array v0, v1, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsErase:[F

    .line 2290
    const/4 v0, 0x5

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsOpacity:[F

    .line 2291
    const/4 v0, 0x5

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsEraseOwn:[F

    .line 2293
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsTop:I

    .line 2298
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsTopBox:Landroid/graphics/RectF;

    .line 2299
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsTmp:Landroid/graphics/RectF;

    .line 2900
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->capsule:Landroid/graphics/Path;

    .line 2901
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->level:Landroid/graphics/Path;

    .line 1542
    iput p1, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    .line 1544
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    new-instance v1, Ldev/flexy/controlcenter/Glass$Slot;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Glass$Slot;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1545
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Glass;->clearBackdrop()V

    .line 1548
    :try_start_c8
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    new-instance v1, Ldev/flexy/controlcenter/Glass$Lite;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Glass$Lite;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1549
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->nativeOk:Z
    :try_end_d5
    .catch Ljava/lang/Throwable; {:try_start_c8 .. :try_end_d5} :catch_d6

    .line 1555
    :goto_d5
    return-void

    .line 1550
    :catch_d6
    move-exception v0

    .line 1551
    iput-boolean v3, p0, Ldev/flexy/controlcenter/Glass;->nativeOk:Z

    .line 1552
    const-string v1, "glass: the live programs do not compile (the flat look over the system blur)"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_d5
.end method

.method static synthetic access$000(FFF)F
    .registers 4

    .prologue
    .line 68
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Glass;->mix(FFF)F

    move-result v0

    return v0
.end method

.method static synthetic access$100(IIF)I
    .registers 4

    .prologue
    .line 68
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Glass;->mixColor(IIF)I

    move-result v0

    return v0
.end method

.method static synthetic access$200()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 68
    sget-object v0, Ldev/flexy/controlcenter/Glass;->E_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 68
    sget-object v0, Ldev/flexy/controlcenter/Glass;->A_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 68
    invoke-static {p0}, Ldev/flexy/controlcenter/Glass;->groupArray(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$500()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 68
    sget-object v0, Ldev/flexy/controlcenter/Glass;->GE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 68
    sget-object v0, Ldev/flexy/controlcenter/Glass;->GA_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 68
    sget-object v0, Ldev/flexy/controlcenter/Glass;->GC_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static adaptGain(F)F
    .registers 6

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    const v4, 0x3eb33333    # 0.35f

    .line 2690
    cmpl-float v1, p0, v4

    if-gtz v1, :cond_a

    .line 2693
    :goto_9
    return v0

    .line 2691
    :cond_a
    const v1, 0x3e4cccce    # 0.20000002f

    .line 2692
    sub-float v2, p0, v4

    neg-float v2, v2

    div-float/2addr v2, v1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v2, v2

    sub-float/2addr v0, v2

    mul-float/2addr v0, v1

    add-float/2addr v0, v4

    .line 2693
    div-float/2addr v0, p0

    goto :goto_9
.end method

.method private bind(Ldev/flexy/controlcenter/Glass$Slot;)V
    .registers 5

    .prologue
    .line 1701
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Slot;->bound:I

    iget v1, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    if-ne v0, v1, :cond_7

    .line 1705
    :goto_6
    return-void

    .line 1702
    :cond_7
    iget-object v0, p1, Ldev/flexy/controlcenter/Glass$Slot;->shader:Landroid/graphics/RuntimeShader;

    const-string v1, "backdrop"

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->bdShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 1703
    iget-object v1, p1, Ldev/flexy/controlcenter/Glass$Slot;->shader:Landroid/graphics/RuntimeShader;

    const-string v2, "backdropFrom"

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_22

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    :goto_1a
    invoke-virtual {v1, v2, v0}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 1704
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    iput v0, p1, Ldev/flexy/controlcenter/Glass$Slot;->bound:I

    goto :goto_6

    .line 1703
    :cond_22
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->bdShader:Landroid/graphics/BitmapShader;

    goto :goto_1a
.end method

.method private bindGroup(Ldev/flexy/controlcenter/Glass$GProg;)V
    .registers 5

    .prologue
    .line 2592
    iget v0, p1, Ldev/flexy/controlcenter/Glass$GProg;->bound:I

    iget v1, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    if-ne v0, v1, :cond_7

    .line 2596
    :goto_6
    return-void

    .line 2593
    :cond_7
    iget-object v0, p1, Ldev/flexy/controlcenter/Glass$GProg;->shader:Landroid/graphics/RuntimeShader;

    const-string v1, "backdrop"

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->bdShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 2594
    iget-object v1, p1, Ldev/flexy/controlcenter/Glass$GProg;->shader:Landroid/graphics/RuntimeShader;

    const-string v2, "backdropFrom"

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_22

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    :goto_1a
    invoke-virtual {v1, v2, v0}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 2595
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    iput v0, p1, Ldev/flexy/controlcenter/Glass$GProg;->bound:I

    goto :goto_6

    .line 2594
    :cond_22
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->bdShader:Landroid/graphics/BitmapShader;

    goto :goto_1a
.end method

.method private static box([IIIII[I)V
    .registers 16

    .prologue
    const/4 v0, 0x0

    .line 2960
    mul-int/lit8 v1, p4, 0x2

    add-int/lit8 v5, v1, 0x1

    .line 2964
    neg-int v1, p4

    move v2, v0

    move v3, v0

    move v4, v0

    :goto_9
    if-gt v1, p4, :cond_29

    .line 2965
    add-int/lit8 v6, p3, -0x1

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    mul-int/2addr v6, p2

    add-int/2addr v6, p1

    aget v6, p0, v6

    .line 2966
    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v4, v7

    .line 2967
    shr-int/lit8 v7, v6, 0x8

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v3, v7

    .line 2968
    and-int/lit16 v6, v6, 0xff

    add-int/2addr v2, v6

    .line 2964
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_29
    move v1, v0

    .line 2970
    :goto_2a
    if-ge v1, p3, :cond_72

    .line 2971
    const/high16 v6, -0x1000000

    div-int v7, v4, v5

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v6, v7

    div-int v7, v3, v5

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    div-int v7, v2, v5

    or-int/2addr v6, v7

    aput v6, p5, v1

    .line 2972
    add-int/lit8 v6, p3, -0x1

    add-int v7, v1, p4

    add-int/lit8 v7, v7, 0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int/2addr v6, p2

    add-int/2addr v6, p1

    aget v6, p0, v6

    .line 2973
    sub-int v7, v1, p4

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    mul-int/2addr v7, p2

    add-int/2addr v7, p1

    aget v7, p0, v7

    .line 2974
    shr-int/lit8 v8, v6, 0x10

    and-int/lit16 v8, v8, 0xff

    shr-int/lit8 v9, v7, 0x10

    and-int/lit16 v9, v9, 0xff

    sub-int/2addr v8, v9

    add-int/2addr v4, v8

    .line 2975
    shr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    shr-int/lit8 v9, v7, 0x8

    and-int/lit16 v9, v9, 0xff

    sub-int/2addr v8, v9

    add-int/2addr v3, v8

    .line 2976
    and-int/lit16 v6, v6, 0xff

    and-int/lit16 v7, v7, 0xff

    sub-int/2addr v6, v7

    add-int/2addr v2, v6

    .line 2970
    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    .line 2978
    :cond_72
    :goto_72
    if-ge v0, p3, :cond_7e

    mul-int v1, v0, p2

    add-int/2addr v1, p1

    aget v2, p5, v0

    aput v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_72

    .line 2979
    :cond_7e
    return-void
.end method

.method private buildGroup()Ldev/flexy/controlcenter/Glass$GSet;
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 2569
    :try_start_1
    new-instance v0, Ldev/flexy/controlcenter/Glass$GSet;

    iget v1, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-eqz v1, :cond_c

    const/4 v1, 0x1

    :goto_8
    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Glass$GSet;-><init>(Z)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_b} :catch_e

    .line 2573
    :goto_b
    return-object v0

    :cond_c
    move v1, v2

    .line 2569
    goto :goto_8

    .line 2570
    :catch_e
    move-exception v0

    .line 2571
    iput-boolean v2, p0, Ldev/flexy/controlcenter/Glass;->groupOk:Z

    .line 2572
    const-string v1, "glass: the group programs do not compile (joined controls drawn alone)"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2573
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private colors(III)V
    .registers 7

    .prologue
    .line 2886
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    .line 2887
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->colorsSet:Z

    if-eqz v1, :cond_a

    iget v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->tint:I

    if-eq v1, p1, :cond_11

    :cond_a
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->shader:Landroid/graphics/RuntimeShader;

    const-string v2, "tint"

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 2888
    :cond_11
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->colorsSet:Z

    if-eqz v1, :cond_19

    iget v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->surface:I

    if-eq v1, p2, :cond_20

    :cond_19
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->shader:Landroid/graphics/RuntimeShader;

    const-string v2, "surface"

    invoke-virtual {v1, v2, p2}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 2889
    :cond_20
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->colorsSet:Z

    if-eqz v1, :cond_28

    iget v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->underColor:I

    if-eq v1, p3, :cond_2f

    .line 2890
    :cond_28
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->shader:Landroid/graphics/RuntimeShader;

    const-string v2, "underColor"

    invoke-virtual {v1, v2, p3}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 2892
    :cond_2f
    iput p1, v0, Ldev/flexy/controlcenter/Glass$Slot;->tint:I

    .line 2893
    iput p2, v0, Ldev/flexy/controlcenter/Glass$Slot;->surface:I

    .line 2894
    iput p3, v0, Ldev/flexy/controlcenter/Glass$Slot;->underColor:I

    .line 2895
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Slot;->colorsSet:Z

    .line 2896
    return-void
.end method

.method private static corner(FFFZ[F)V
    .registers 17

    .prologue
    .line 1920
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v0

    .line 1921
    const/4 v0, 0x0

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1923
    const/high16 v0, 0x40000000    # 2.0f

    .line 1924
    if-eqz p3, :cond_52

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_52

    .line 1925
    const/4 v0, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    div-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1926
    const/high16 v1, 0x3f800000    # 1.0f

    const v3, 0x3f2aaaab

    mul-float/2addr v0, v3

    add-float/2addr v0, v1

    mul-float v1, v2, v0

    .line 1927
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide v8, 0x3fd2beb5b2d4d402L    # 0.29289

    float-to-double v10, v2

    mul-double/2addr v8, v10

    float-to-double v10, v1

    div-double/2addr v8, v10

    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->log(D)D

    move-result-wide v6

    neg-double v6, v6

    div-double/2addr v4, v6

    double-to-float v0, v4

    .line 1929
    :goto_48
    const/4 v3, 0x0

    aput v2, p4, v3

    .line 1930
    const/4 v2, 0x1

    aput v1, p4, v2

    .line 1931
    const/4 v1, 0x2

    aput v0, p4, v1

    .line 1932
    return-void

    :cond_52
    move v1, v2

    goto :goto_48
.end method

.method private drawLive(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FLandroid/graphics/RectF;FZZFFLdev/flexy/controlcenter/Glass$Press;)V
    .registers 23

    .prologue
    .line 2034
    invoke-direct {p0}, Ldev/flexy/controlcenter/Glass;->nextLite()Ldev/flexy/controlcenter/Glass$Lite;

    move-result-object v9

    .line 2035
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p10

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2036
    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 2037
    if-gtz v10, :cond_16

    .line 2122
    :goto_15
    return-void

    .line 2038
    :cond_16
    if-eqz p8, :cond_29

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual/range {p5 .. p5}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    move/from16 v0, p6

    move/from16 v1, p7

    invoke-static {v2, v3, v0, v1, v4}, Ldev/flexy/controlcenter/Capsule;->corner(FFFZ[F)V

    .line 2039
    :cond_29
    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/Glass;->eraseOf(Ldev/flexy/controlcenter/Glass$Look;)F

    move-result v8

    .line 2040
    const v2, 0x3b03126f    # 0.002f

    cmpl-float v2, v8, v2

    if-lez v2, :cond_ac

    .line 2041
    iget-object v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->erase:Landroid/graphics/RuntimeShader;

    iput-object v2, p0, Ldev/flexy/controlcenter/Glass;->uShader:Landroid/graphics/RuntimeShader;

    .line 2042
    iget-object v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->ev:[F

    iput-object v2, p0, Ldev/flexy/controlcenter/Glass;->uV:[F

    .line 2043
    sget-object v2, Ldev/flexy/controlcenter/Glass;->E_NAMES:[Ljava/lang/String;

    iput-object v2, p0, Ldev/flexy/controlcenter/Glass;->uNames:[Ljava/lang/String;

    .line 2044
    const/4 v3, 0x0

    iget v4, p3, Landroid/graphics/RectF;->left:F

    iget v5, p3, Landroid/graphics/RectF;->top:F

    iget v6, p3, Landroid/graphics/RectF;->right:F

    iget v7, p3, Landroid/graphics/RectF;->bottom:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2045
    const/4 v2, 0x1

    iget-object v3, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v6, 0x2

    aget v5, v5, v6

    invoke-direct {p0, v2, v3, v4, v5}, Ldev/flexy/controlcenter/Glass;->uniform(IFFF)V

    .line 2046
    if-eqz p8, :cond_2bd

    .line 2047
    const/4 v3, 0x2

    move-object/from16 v0, p5

    iget v4, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p5

    iget v5, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p5

    iget v6, v0, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p5

    iget v7, v0, Landroid/graphics/RectF;->bottom:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2048
    const/4 v2, 0x3

    iget-object v3, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v6, 0x2

    aget v5, v5, v6

    invoke-direct {p0, v2, v3, v4, v5}, Ldev/flexy/controlcenter/Glass;->uniform(IFFF)V

    .line 2049
    const/4 v3, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move/from16 v4, p9

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2053
    :goto_94
    const/4 v2, 0x5

    invoke-direct {p0, v2, v8}, Ldev/flexy/controlcenter/Glass;->uniform(IF)V

    .line 2054
    iget-object v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->erasePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2055
    const/high16 v7, 0x3f800000    # 1.0f

    iget-object v8, v9, Ldev/flexy/controlcenter/Glass$Lite;->erasePaint:Landroid/graphics/Paint;

    move-object v2, p1

    move-object v3, p3

    move-object/from16 v4, p5

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-static/range {v2 .. v8}, Ldev/flexy/controlcenter/Glass;->rects(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;ZFFLandroid/graphics/Paint;)V

    .line 2057
    :cond_ac
    iget-object v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->add:Landroid/graphics/RuntimeShader;

    iput-object v2, p0, Ldev/flexy/controlcenter/Glass;->uShader:Landroid/graphics/RuntimeShader;

    .line 2058
    iget-object v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->av:[F

    iput-object v2, p0, Ldev/flexy/controlcenter/Glass;->uV:[F

    .line 2059
    sget-object v2, Ldev/flexy/controlcenter/Glass;->A_NAMES:[Ljava/lang/String;

    iput-object v2, p0, Ldev/flexy/controlcenter/Glass;->uNames:[Ljava/lang/String;

    .line 2060
    const/4 v3, 0x0

    iget v4, p3, Landroid/graphics/RectF;->left:F

    iget v5, p3, Landroid/graphics/RectF;->top:F

    iget v6, p3, Landroid/graphics/RectF;->right:F

    iget v7, p3, Landroid/graphics/RectF;->bottom:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2061
    const/4 v2, 0x1

    iget-object v3, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v6, 0x2

    aget v5, v5, v6

    invoke-direct {p0, v2, v3, v4, v5}, Ldev/flexy/controlcenter/Glass;->uniform(IFFF)V

    .line 2062
    if-eqz p8, :cond_2c8

    .line 2063
    const/4 v3, 0x2

    move-object/from16 v0, p5

    iget v4, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p5

    iget v5, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p5

    iget v6, v0, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p5

    iget v7, v0, Landroid/graphics/RectF;->bottom:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2064
    const/4 v2, 0x3

    iget-object v3, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v6, 0x2

    aget v5, v5, v6

    invoke-direct {p0, v2, v3, v4, v5}, Ldev/flexy/controlcenter/Glass;->uniform(IFFF)V

    .line 2065
    const/4 v3, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move/from16 v4, p9

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2069
    :goto_10c
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2d3

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    .line 2070
    :goto_113
    iget v3, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz v3, :cond_2d6

    iget v3, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 2071
    :goto_119
    iget-boolean v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->colorsSet:Z

    if-eqz v4, :cond_121

    iget v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->ground:I

    if-eq v4, v2, :cond_128

    :cond_121
    iget-object v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->add:Landroid/graphics/RuntimeShader;

    const-string v5, "ground"

    invoke-virtual {v4, v5, v2}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 2072
    :cond_128
    iget-boolean v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->colorsSet:Z

    if-eqz v4, :cond_132

    iget v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->tint:I

    iget v5, p2, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    if-eq v4, v5, :cond_13b

    :cond_132
    iget-object v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->add:Landroid/graphics/RuntimeShader;

    const-string v5, "tint"

    iget v6, p2, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    invoke-virtual {v4, v5, v6}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 2073
    :cond_13b
    iget-boolean v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->colorsSet:Z

    if-eqz v4, :cond_143

    iget v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->surface:I

    if-eq v4, v3, :cond_14a

    :cond_143
    iget-object v4, v9, Ldev/flexy/controlcenter/Glass$Lite;->add:Landroid/graphics/RuntimeShader;

    const-string v5, "surface"

    invoke-virtual {v4, v5, v3}, Landroid/graphics/RuntimeShader;->setColorUniform(Ljava/lang/String;I)V

    .line 2074
    :cond_14a
    iput v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->ground:I

    .line 2075
    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    iput v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->tint:I

    .line 2076
    iput v3, v9, Ldev/flexy/controlcenter/Glass$Lite;->surface:I

    .line 2077
    const/4 v2, 0x1

    iput-boolean v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->colorsSet:Z

    .line 2078
    const/4 v3, 0x5

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v2

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v2

    iget v6, p2, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    iget v7, p2, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2079
    const/4 v3, 0x6

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->lightX:F

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->lightY:F

    iget v6, p2, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    iget v7, p2, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2080
    const/4 v3, 0x7

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v2

    iget v5, p2, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    iget v6, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v6, v2

    iget v7, p2, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2081
    const/16 v3, 0x8

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v2

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v2

    iget v6, p2, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    iget v7, p2, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2083
    const/16 v2, 0x9

    iget v3, p2, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v4

    iget v4, p2, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v5

    invoke-direct {p0, v2, v3, v4}, Ldev/flexy/controlcenter/Glass;->uniform(IFF)V

    .line 2084
    if-eqz p11, :cond_2da

    move-object/from16 v0, p11

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v3, 0x3a03126f    # 5.0E-4f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2da

    .line 2085
    const/16 v3, 0xa

    invoke-virtual/range {p11 .. p11}, Ldev/flexy/controlcenter/Glass$Press;->highlightX()F

    move-result v4

    invoke-virtual/range {p11 .. p11}, Ldev/flexy/controlcenter/Glass$Press;->highlightY()F

    move-result v5

    move-object/from16 v0, p11

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v2, v0, Ldev/flexy/controlcenter/Glass$Press;->glow:F

    mul-float/2addr v6, v2

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v7, v2, p4

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2091
    :goto_1d2
    const/16 v3, 0xb

    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    int-to-float v4, v2

    iget v5, p2, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    const/high16 v2, 0x3f800000    # 1.0f

    iget v6, p2, Ldev/flexy/controlcenter/Glass$Look;->edgeWidth:F

    iget v7, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v7, p4

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 2092
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v7, 0x2

    if-ne v2, v7, :cond_2e7

    const/high16 v2, 0x3f000000    # 0.5f

    iget v7, p2, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    mul-float/2addr v7, v2

    :goto_1f5
    move-object v2, p0

    .line 2091
    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2100
    iget v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->edgeBound:I

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->edgeVersion:I

    if-eq v2, v3, :cond_210

    .line 2101
    iget-object v3, v9, Ldev/flexy/controlcenter/Glass$Lite;->add:Landroid/graphics/RuntimeShader;

    const-string v4, "edgeTex"

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->edgeShader:Landroid/graphics/BitmapShader;

    if-eqz v2, :cond_2eb

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->edgeShader:Landroid/graphics/BitmapShader;

    :goto_209
    invoke-virtual {v3, v4, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 2102
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->edgeVersion:I

    iput v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->edgeBound:I

    .line 2104
    :cond_210
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2f1

    iget-boolean v2, p2, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    if-eqz v2, :cond_2f1

    if-nez p8, :cond_2f1

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->edgeShader:Landroid/graphics/BitmapShader;

    if-eqz v2, :cond_2f1

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->edgeStrength:F

    const v3, 0x3b03126f    # 0.002f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2f1

    .line 2106
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->edgeW:I

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->edgeOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    .line 2107
    iget v3, p0, Ldev/flexy/controlcenter/Glass;->edgeH:I

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->edgeOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float v7, v3, v4

    .line 2108
    const/16 v3, 0xc

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    mul-float/2addr v4, v2

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    mul-float/2addr v5, v7

    iget v6, p0, Ldev/flexy/controlcenter/Glass;->localTx:F

    iget v8, p0, Ldev/flexy/controlcenter/Glass;->viewX:F

    add-float/2addr v6, v8

    iget-object v8, p0, Ldev/flexy/controlcenter/Glass;->edgeOnScreen:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v8

    mul-float/2addr v6, v2

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->localTy:F

    iget v8, p0, Ldev/flexy/controlcenter/Glass;->viewY:F

    add-float/2addr v2, v8

    iget-object v8, p0, Ldev/flexy/controlcenter/Glass;->edgeOnScreen:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v8

    mul-float/2addr v7, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2111
    const/16 v3, 0xd

    const/high16 v2, 0x40300000    # 2.75f

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v2

    const/high16 v2, 0x40e00000    # 7.0f

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v2

    iget v6, p0, Ldev/flexy/controlcenter/Glass;->edgeStrength:F

    const/4 v7, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 2116
    :goto_27e
    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    add-float v7, v2, v3

    .line 2117
    iget v2, p2, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2a9

    .line 2118
    const/high16 v2, 0x40200000    # 2.5f

    iget v3, p2, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    mul-float/2addr v2, v3

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v3

    iget v3, p2, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v2, v3

    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 2120
    :cond_2a9
    iget-object v2, v9, Ldev/flexy/controlcenter/Glass$Lite;->addPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2121
    iget-object v8, v9, Ldev/flexy/controlcenter/Glass$Lite;->addPaint:Landroid/graphics/Paint;

    move-object v2, p1

    move-object v3, p3

    move-object/from16 v4, p5

    move/from16 v5, p8

    move/from16 v6, p9

    invoke-static/range {v2 .. v8}, Ldev/flexy/controlcenter/Glass;->rects(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;ZFFLandroid/graphics/Paint;)V

    goto/16 :goto_15

    .line 2051
    :cond_2bd
    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    goto/16 :goto_94

    .line 2067
    :cond_2c8
    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    goto/16 :goto_10c

    .line 2069
    :cond_2d3
    const/4 v2, 0x0

    goto/16 :goto_113

    .line 2070
    :cond_2d6
    iget v3, p2, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    goto/16 :goto_119

    .line 2088
    :cond_2da
    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    goto/16 :goto_1d2

    .line 2092
    :cond_2e7
    iget v7, p2, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    goto/16 :goto_1f5

    .line 2101
    :cond_2eb
    invoke-direct {p0}, Ldev/flexy/controlcenter/Glass;->edgeDummy()Landroid/graphics/BitmapShader;

    move-result-object v2

    goto/16 :goto_209

    .line 2113
    :cond_2f1
    const/16 v3, 0xd

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    goto :goto_27e
.end method

.method private drawShapes(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V
    .registers 31

    .prologue
    .line 1937
    move-object/from16 v0, p0

    iget v9, v0, Ldev/flexy/controlcenter/Glass;->underColor:I

    .line 1938
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Ldev/flexy/controlcenter/Glass;->underColor:I

    .line 1939
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v10

    .line 1940
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v18

    .line 1941
    const/4 v3, 0x0

    cmpg-float v3, v10, v3

    if-lez v3, :cond_20

    const/4 v3, 0x0

    cmpg-float v3, v18, v3

    if-lez v3, :cond_20

    const/4 v3, 0x0

    cmpg-float v3, p10, v3

    if-gtz v3, :cond_21

    .line 2021
    :cond_20
    :goto_20
    return-void

    .line 1942
    :cond_21
    if-eqz p6, :cond_76

    const/4 v3, 0x0

    cmpl-float v3, p9, v3

    if-lez v3, :cond_76

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_76

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_76

    const/4 v11, 0x1

    .line 1943
    :goto_3b
    move/from16 v0, v18

    invoke-static {v10, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v7, v3, v4

    .line 1944
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    move/from16 v0, v18

    move/from16 v1, p4

    move/from16 v2, p5

    invoke-static {v10, v0, v1, v2, v3}, Ldev/flexy/controlcenter/Capsule;->corner(FFFZ[F)V

    .line 1947
    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-eqz v3, :cond_78

    move-object/from16 v0, p0

    iget-boolean v3, v0, Ldev/flexy/controlcenter/Glass;->nativeOk:Z

    if-eqz v3, :cond_78

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move-object/from16 v14, p11

    .line 1948
    invoke-direct/range {v3 .. v14}, Ldev/flexy/controlcenter/Glass;->drawLive(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FLandroid/graphics/RectF;FZZFFLdev/flexy/controlcenter/Glass$Press;)V

    goto :goto_20

    .line 1942
    :cond_76
    const/4 v11, 0x0

    goto :goto_3b

    .line 1951
    :cond_78
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/Glass;->nextSlot()Ldev/flexy/controlcenter/Glass$Slot;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    .line 1952
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    iget-object v3, v3, Ldev/flexy/controlcenter/Glass$Slot;->shader:Landroid/graphics/RuntimeShader;

    move-object/from16 v0, p0

    iput-object v3, v0, Ldev/flexy/controlcenter/Glass;->uShader:Landroid/graphics/RuntimeShader;

    .line 1953
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    iget-object v3, v3, Ldev/flexy/controlcenter/Glass$Slot;->v:[F

    move-object/from16 v0, p0

    iput-object v3, v0, Ldev/flexy/controlcenter/Glass;->uV:[F

    .line 1954
    sget-object v3, Ldev/flexy/controlcenter/Glass;->NAMES:[Ljava/lang/String;

    move-object/from16 v0, p0

    iput-object v3, v0, Ldev/flexy/controlcenter/Glass;->uNames:[Ljava/lang/String;

    .line 1955
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v3, v4

    .line 1956
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v4, v5

    .line 1957
    const/16 v5, 0xd

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->mixT:F

    move-object/from16 v0, p0

    invoke-direct {v0, v5, v6}, Ldev/flexy/controlcenter/Glass;->uniform(IF)V

    .line 1958
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    mul-float v14, v5, v3

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    mul-float v15, v5, v4

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->localTx:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->viewX:F

    add-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v6

    mul-float v16, v5, v3

    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/Glass;->localTy:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->viewY:F

    add-float/2addr v3, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v5

    mul-float v17, v3, v4

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v17}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1961
    const/4 v13, 0x1

    move-object/from16 v0, p3

    iget v14, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p3

    iget v15, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p3

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v16, v0

    move-object/from16 v0, p3

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v17, v0

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v17}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1962
    const/4 v3, 0x2

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v6, 0x1

    aget v5, v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v8, 0x2

    aget v6, v6, v8

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4, v5, v6}, Ldev/flexy/controlcenter/Glass;->uniform(IFFF)V

    .line 1963
    if-eqz v11, :cond_38d

    .line 1964
    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->height()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    move/from16 v0, p7

    move/from16 v1, p8

    invoke-static {v3, v4, v0, v1, v5}, Ldev/flexy/controlcenter/Capsule;->corner(FFFZ[F)V

    .line 1965
    const/16 v13, 0xe

    move-object/from16 v0, p6

    iget v14, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p6

    iget v15, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p6

    iget v0, v0, Landroid/graphics/RectF;->right:F

    move/from16 v16, v0

    move-object/from16 v0, p6

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    move/from16 v17, v0

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v17}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1966
    const/16 v3, 0xf

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v6, 0x1

    aget v5, v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/Glass;->cornerB:[F

    const/4 v8, 0x2

    aget v6, v6, v8

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4, v5, v6}, Ldev/flexy/controlcenter/Glass;->uniform(IFFF)V

    .line 1967
    const/16 v13, 0x10

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v12, p0

    move/from16 v14, p9

    invoke-direct/range {v12 .. v17}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1971
    :goto_18e
    const/4 v4, 0x3

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v5

    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    mul-float/2addr v5, v7

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v6

    move-object/from16 v0, p2

    iget v6, v0, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    mul-float/2addr v6, v7

    .line 1972
    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    move-object/from16 v0, p2

    iget v7, v0, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    move-object/from16 v0, p2

    iget v8, v0, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    move-object/from16 v3, p0

    .line 1971
    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1974
    move-object/from16 v0, p2

    iget v8, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 1975
    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1f4

    .line 1976
    if-eqz v11, :cond_39c

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p6

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/Glass;->luminance(Landroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v3

    .line 1977
    :goto_1d9
    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_1f4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3}, Ldev/flexy/controlcenter/Glass;->adaptGain(F)F

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v3, v5

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v0, p2

    iget v6, v0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float/2addr v3, v5

    add-float/2addr v3, v4

    mul-float/2addr v8, v3

    .line 1979
    :cond_1f4
    const/4 v4, 0x4

    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    move-object/from16 v0, p2

    iget v6, v0, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    move-object/from16 v0, p2

    iget v7, v0, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1980
    const/4 v3, 0x5

    move-object/from16 v0, p2

    iget v4, v0, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4}, Ldev/flexy/controlcenter/Glass;->uniform(IF)V

    .line 1981
    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    move-object/from16 v0, p2

    iget v4, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4, v9}, Ldev/flexy/controlcenter/Glass;->colors(III)V

    .line 1982
    ushr-int/lit8 v3, v9, 0x18

    if-eqz v3, :cond_257

    .line 1983
    const/16 v4, 0x11

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->under:Landroid/graphics/RectF;

    iget v5, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->under:Landroid/graphics/RectF;

    iget v6, v3, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->under:Landroid/graphics/RectF;

    iget v7, v3, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->under:Landroid/graphics/RectF;

    iget v8, v3, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1984
    const/16 v4, 0x12

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->underSx:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->underSy:F

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1986
    :cond_257
    const/4 v4, 0x6

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v3

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v6, v3

    move-object/from16 v0, p2

    iget v7, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    move-object/from16 v0, p2

    iget v8, v0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1987
    const/4 v4, 0x7

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->lightX:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->lightY:F

    move-object/from16 v0, p2

    iget v7, v0, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    move-object/from16 v0, p2

    iget v8, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1988
    const/16 v4, 0x8

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v3

    move-object/from16 v0, p2

    iget v6, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v7, v3

    move-object/from16 v0, p2

    iget v8, v0, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1989
    const/16 v4, 0x9

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v3

    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v6, v3

    move-object/from16 v0, p2

    iget v7, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    move-object/from16 v0, p2

    iget v8, v0, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1991
    const/16 v3, 0xa

    move-object/from16 v0, p2

    iget v4, v0, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v5

    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v6

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4, v5}, Ldev/flexy/controlcenter/Glass;->uniform(IFF)V

    .line 1992
    if-eqz p11, :cond_3a7

    move-object/from16 v0, p11

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v4, 0x3a03126f    # 5.0E-4f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3a7

    .line 1993
    const/16 v4, 0xb

    invoke-virtual/range {p11 .. p11}, Ldev/flexy/controlcenter/Glass$Press;->highlightX()F

    move-result v5

    invoke-virtual/range {p11 .. p11}, Ldev/flexy/controlcenter/Glass$Press;->highlightY()F

    move-result v6

    move-object/from16 v0, p11

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v7, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Press;->glow:F

    mul-float/2addr v7, v3

    const/high16 v3, 0x3fc00000    # 1.5f

    .line 1994
    move/from16 v0, v18

    invoke-static {v10, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v8, v3

    move-object/from16 v3, p0

    .line 1993
    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    .line 1998
    :goto_315
    const/16 v3, 0xc

    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v0, p10

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    int-to-float v5, v5

    move-object/from16 v0, p2

    iget v6, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4, v5, v6}, Ldev/flexy/controlcenter/Glass;->uniform(IFFF)V

    .line 2000
    move-object/from16 v0, p2

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v4

    const/4 v4, 0x0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    add-float/2addr v3, v4

    .line 2001
    move-object/from16 v0, p2

    iget v4, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_486

    .line 2002
    const/high16 v4, 0x40200000    # 2.5f

    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    mul-float/2addr v4, v5

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v5

    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    move v9, v3

    .line 2004
    :goto_366
    if-nez v11, :cond_3b5

    .line 2005
    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->left:F

    sub-float v4, v3, v9

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->top:F

    sub-float v5, v3, v9

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->right:F

    add-float v6, v3, v9

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    add-float v7, v3, v9

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    iget-object v8, v3, Ldev/flexy/controlcenter/Glass$Slot;->paint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_20

    .line 1969
    :cond_38d
    const/16 v13, 0x10

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v12, p0

    invoke-direct/range {v12 .. v17}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    goto/16 :goto_18e

    .line 1976
    :cond_39c
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-direct {v0, v1, v3}, Ldev/flexy/controlcenter/Glass;->luminance(Landroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v3

    goto/16 :goto_1d9

    .line 1996
    :cond_3a7
    const/16 v4, 0xb

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->uniform(IFFFF)V

    goto/16 :goto_315

    .line 2010
    :cond_3b5
    const/4 v3, 0x0

    move-object/from16 v0, p6

    iget v4, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p3

    iget v5, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v5

    move-object/from16 v0, p3

    iget v5, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p6

    iget v6, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 2011
    const/4 v4, 0x0

    move-object/from16 v0, p6

    iget v5, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p3

    iget v6, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v6

    move-object/from16 v0, p3

    iget v6, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p6

    iget v7, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 2012
    const/high16 v5, 0x3e800000    # 0.25f

    mul-float v5, v5, p9

    add-float v7, v9, v5

    .line 2013
    mul-float/2addr v3, v3

    mul-float/2addr v4, v4

    add-float/2addr v3, v4

    mul-float v4, p9, p9

    cmpg-float v3, v3, v4

    if-gez v3, :cond_43e

    .line 2014
    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p6

    iget v4, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float v4, v3, v7

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p6

    iget v5, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float v5, v3, v7

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p6

    iget v6, v0, Landroid/graphics/RectF;->right:F

    .line 2015
    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float v6, v3, v7

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p6

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3, v8}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v7, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    iget-object v8, v3, Ldev/flexy/controlcenter/Glass$Slot;->paint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    .line 2014
    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_20

    .line 2018
    :cond_43e
    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->left:F

    sub-float v4, v3, v9

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->top:F

    sub-float v5, v3, v9

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->right:F

    add-float v6, v3, v9

    move-object/from16 v0, p3

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    add-float v7, v3, v9

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    iget-object v8, v3, Ldev/flexy/controlcenter/Glass$Slot;->paint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2019
    move-object/from16 v0, p6

    iget v3, v0, Landroid/graphics/RectF;->left:F

    sub-float v4, v3, v9

    move-object/from16 v0, p6

    iget v3, v0, Landroid/graphics/RectF;->top:F

    sub-float v5, v3, v9

    move-object/from16 v0, p6

    iget v3, v0, Landroid/graphics/RectF;->right:F

    add-float v6, v3, v9

    move-object/from16 v0, p6

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    add-float v7, v3, v9

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->cur:Ldev/flexy/controlcenter/Glass$Slot;

    iget-object v8, v3, Ldev/flexy/controlcenter/Glass$Slot;->paint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_20

    :cond_486
    move v9, v3

    goto/16 :goto_366
.end method

.method private edgeDummy()Landroid/graphics/BitmapShader;
    .registers 2

    .prologue
    .line 1751
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeDummy:Landroid/graphics/BitmapShader;

    if-nez v0, :cond_e

    invoke-static {}, Ldev/flexy/controlcenter/Glass;->grey()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Glass;->linear(Landroid/graphics/Bitmap;)Landroid/graphics/BitmapShader;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeDummy:Landroid/graphics/BitmapShader;

    .line 1752
    :cond_e
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeDummy:Landroid/graphics/BitmapShader;

    return-object v0
.end method

.method private eraseCovering(Ldev/flexy/controlcenter/Glass$Look;)F
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 2401
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_7

    .line 2402
    :cond_6
    :goto_6
    return v0

    :cond_7
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Glass;->fillOf(Ldev/flexy/controlcenter/Glass$Look;)F

    move-result v1

    const v2, 0x3f7eb852    # 0.995f

    cmpl-float v1, v1, v2

    if-gez v1, :cond_6

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_6
.end method

.method static gravityAngle(FFF)F
    .registers 10

    .prologue
    const/high16 v6, 0x3f000000    # 0.5f

    .line 1844
    mul-float v0, p0, v6

    float-to-double v2, p2

    float-to-double v4, p1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-float v1, v2

    mul-float/2addr v1, v6

    add-float/2addr v0, v1

    return v0
.end method

.method private static grey()Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    const/4 v1, 0x1

    .line 1597
    sget-object v0, Ldev/flexy/controlcenter/Glass;->grey:Landroid/graphics/Bitmap;

    if-nez v0, :cond_13

    .line 1598
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1599
    const v1, -0x919396

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 1600
    sput-object v0, Ldev/flexy/controlcenter/Glass;->grey:Landroid/graphics/Bitmap;

    .line 1602
    :cond_13
    sget-object v0, Ldev/flexy/controlcenter/Glass;->grey:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private static groupArray(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 2186
    sget-object v2, Ldev/flexy/controlcenter/Glass;->G_ARRAYS:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_5
    if-ge v1, v3, :cond_10

    aget-object v4, v2, v1

    .line 2187
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    const/4 v0, 0x1

    .line 2189
    :cond_10
    return v0

    .line 2186
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method private groupLuminance(I)F
    .registers 7

    .prologue
    const/4 v4, 0x0

    .line 2649
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->luma:Ldev/flexy/controlcenter/Glass$Luma;

    .line 2650
    if-eqz v0, :cond_9

    iget-boolean v1, p0, Ldev/flexy/controlcenter/Glass;->real:Z

    if-nez v1, :cond_c

    :cond_9
    const/high16 v0, -0x40800000    # -1.0f

    .line 2657
    :cond_b
    :goto_b
    return v0

    .line 2651
    :cond_c
    invoke-direct {p0, v0, p1}, Ldev/flexy/controlcenter/Glass;->lumaGroup(Ldev/flexy/controlcenter/Glass$Luma;I)F

    move-result v0

    .line 2652
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lumaFrom:Ldev/flexy/controlcenter/Glass$Luma;

    .line 2653
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_b

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    if-eqz v2, :cond_b

    if-eqz v1, :cond_b

    .line 2654
    invoke-direct {p0, v1, p1}, Ldev/flexy/controlcenter/Glass;->lumaGroup(Ldev/flexy/controlcenter/Glass$Luma;I)F

    move-result v1

    .line 2655
    cmpl-float v2, v1, v4

    if-ltz v2, :cond_b

    cmpl-float v2, v0, v4

    if-ltz v2, :cond_b

    sub-float/2addr v0, v1

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_b
.end method

.method private static linear(Landroid/graphics/Bitmap;)Landroid/graphics/BitmapShader;
    .registers 4

    .prologue
    .line 1694
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, p0, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 1695
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setFilterMode(I)V

    .line 1696
    return-object v0
.end method

.method private lumaGroup(Ldev/flexy/controlcenter/Glass$Luma;I)F
    .registers 13

    .prologue
    const/4 v3, 0x0

    .line 2661
    .line 2663
    const/4 v2, 0x0

    move v0, v3

    move v1, v3

    :goto_4
    if-ge v2, p2, :cond_41

    .line 2664
    mul-int/lit8 v4, v2, 0x4

    .line 2665
    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->gsTmp:Landroid/graphics/RectF;

    iget-object v6, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    aget v6, v6, v4

    iget-object v7, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    add-int/lit8 v8, v4, 0x1

    aget v7, v7, v8

    iget-object v8, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    add-int/lit8 v9, v4, 0x2

    aget v8, v8, v9

    iget-object v9, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    add-int/lit8 v4, v4, 0x3

    aget v4, v9, v4

    invoke-virtual {v5, v6, v7, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2666
    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->gsTmp:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v4}, Ldev/flexy/controlcenter/Glass;->lumaRect(Ldev/flexy/controlcenter/Glass$Luma;Landroid/graphics/RectF;)F

    move-result v4

    .line 2667
    cmpg-float v5, v4, v3

    if-gez v5, :cond_30

    .line 2663
    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 2668
    :cond_30
    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->gsTmp:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v6, p0, Ldev/flexy/controlcenter/Glass;->gsTmp:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v5, v6

    .line 2669
    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    .line 2670
    add-float/2addr v0, v5

    goto :goto_2d

    .line 2672
    :cond_41
    cmpl-float v2, v0, v3

    if-lez v2, :cond_48

    div-float v0, v1, v0

    :goto_47
    return v0

    :cond_48
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_47
.end method

.method private lumaOf(Ldev/flexy/controlcenter/Glass$Luma;Landroid/graphics/RectF;Landroid/graphics/RectF;)F
    .registers 10

    .prologue
    const/4 v5, 0x0

    .line 2713
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/Glass;->lumaRect(Ldev/flexy/controlcenter/Glass$Luma;Landroid/graphics/RectF;)F

    move-result v0

    .line 2714
    if-nez p3, :cond_8

    .line 2720
    :cond_7
    :goto_7
    return v0

    .line 2715
    :cond_8
    invoke-direct {p0, p1, p3}, Ldev/flexy/controlcenter/Glass;->lumaRect(Ldev/flexy/controlcenter/Glass$Luma;Landroid/graphics/RectF;)F

    move-result v1

    .line 2716
    cmpg-float v2, v0, v5

    if-gez v2, :cond_12

    move v0, v1

    goto :goto_7

    .line 2717
    :cond_12
    cmpg-float v2, v1, v5

    if-ltz v2, :cond_7

    .line 2718
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v2, v3

    .line 2719
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v3, v4

    .line 2720
    add-float v4, v2, v3

    cmpl-float v4, v4, v5

    if-lez v4, :cond_7

    mul-float/2addr v0, v2

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    add-float v1, v2, v3

    div-float/2addr v0, v1

    goto :goto_7
.end method

.method private lumaRect(Ldev/flexy/controlcenter/Glass$Luma;Landroid/graphics/RectF;)F
    .registers 9

    .prologue
    .line 2724
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->viewX:F

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    .line 2725
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->viewY:F

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    .line 2726
    iget v2, p2, Landroid/graphics/RectF;->left:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    mul-float/2addr v2, v3

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->localTx:F

    add-float/2addr v2, v3

    add-float/2addr v2, v0

    iget v3, p2, Landroid/graphics/RectF;->top:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    mul-float/2addr v3, v4

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->localTy:F

    add-float/2addr v3, v4

    add-float/2addr v3, v1

    iget v4, p2, Landroid/graphics/RectF;->right:F

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    mul-float/2addr v4, v5

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->localTx:F

    add-float/2addr v4, v5

    add-float/2addr v0, v4

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    mul-float/2addr v4, v5

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->localTy:F

    add-float/2addr v4, v5

    add-float/2addr v1, v4

    invoke-virtual {p1, v2, v3, v0, v1}, Ldev/flexy/controlcenter/Glass$Luma;->mean(FFFF)F

    move-result v0

    return v0
.end method

.method private luminance(Landroid/graphics/RectF;Landroid/graphics/RectF;)F
    .registers 8

    .prologue
    const/4 v4, 0x0

    .line 2701
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->luma:Ldev/flexy/controlcenter/Glass$Luma;

    .line 2702
    if-eqz v0, :cond_9

    iget-boolean v1, p0, Ldev/flexy/controlcenter/Glass;->real:Z

    if-nez v1, :cond_c

    :cond_9
    const/high16 v0, -0x40800000    # -1.0f

    .line 2709
    :cond_b
    :goto_b
    return v0

    .line 2703
    :cond_c
    invoke-direct {p0, v0, p1, p2}, Ldev/flexy/controlcenter/Glass;->lumaOf(Ldev/flexy/controlcenter/Glass$Luma;Landroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v0

    .line 2704
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lumaFrom:Ldev/flexy/controlcenter/Glass$Luma;

    .line 2705
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_b

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    if-eqz v2, :cond_b

    if-eqz v1, :cond_b

    .line 2706
    invoke-direct {p0, v1, p1, p2}, Ldev/flexy/controlcenter/Glass;->lumaOf(Ldev/flexy/controlcenter/Glass$Luma;Landroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v1

    .line 2707
    cmpl-float v2, v1, v4

    if-ltz v2, :cond_b

    cmpl-float v2, v0, v4

    if-ltz v2, :cond_b

    sub-float/2addr v0, v1

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_b
.end method

.method private static mix(FFF)F
    .registers 4

    .prologue
    .line 3189
    sub-float v0, p1, p0

    mul-float/2addr v0, p2

    add-float/2addr v0, p0

    return v0
.end method

.method private static mixColor(IIF)I
    .registers 11

    .prologue
    .line 3193
    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v6, v0, 0xff

    .line 3194
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v5, v0, 0xff

    .line 3195
    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v3, v0, 0xff

    .line 3196
    and-int/lit16 v1, p0, 0xff

    .line 3197
    ushr-int/lit8 v0, p1, 0x18

    and-int/lit16 v7, v0, 0xff

    .line 3198
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v4, v0, 0xff

    .line 3199
    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v2, v0, 0xff

    .line 3200
    and-int/lit16 v0, p1, 0xff

    .line 3202
    if-nez v6, :cond_21

    move v1, v0

    move v3, v2

    move v5, v4

    .line 3207
    :cond_21
    if-nez v7, :cond_26

    move v0, v1

    move v2, v3

    move v4, v5

    .line 3212
    :cond_26
    int-to-float v6, v6

    int-to-float v7, v7

    invoke-static {v6, v7, p2}, Ldev/flexy/controlcenter/Glass;->mix(FFF)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    shl-int/lit8 v6, v6, 0x18

    int-to-float v5, v5

    int-to-float v4, v4

    invoke-static {v5, v4, p2}, Ldev/flexy/controlcenter/Glass;->mix(FFF)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v4, v6

    int-to-float v3, v3

    int-to-float v2, v2

    .line 3213
    invoke-static {v3, v2, p2}, Ldev/flexy/controlcenter/Glass;->mix(FFF)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v4

    int-to-float v1, v1

    int-to-float v0, v0

    invoke-static {v1, v0, p2}, Ldev/flexy/controlcenter/Glass;->mix(FFF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    or-int/2addr v0, v2

    .line 3212
    return v0
.end method

.method private nextGroupSet()Ldev/flexy/controlcenter/Glass$GSet;
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 2537
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->groupOk:Z

    if-nez v0, :cond_7

    move-object v0, v2

    .line 2554
    :cond_6
    :goto_6
    return-object v0

    .line 2538
    :cond_7
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-nez v0, :cond_32

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsCapture:Ljava/util/ArrayList;

    .line 2540
    :goto_d
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->nextGroup:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_35

    .line 2541
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->nextGroup:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$GSet;

    .line 2549
    :goto_1d
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->nextGroup:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ldev/flexy/controlcenter/Glass;->nextGroup:I

    .line 2550
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->erase:Ldev/flexy/controlcenter/Glass$GProg;

    if-nez v1, :cond_6

    .line 2551
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/Glass;->bindGroup(Ldev/flexy/controlcenter/Glass$GProg;)V

    .line 2552
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/Glass;->bindGroup(Ldev/flexy/controlcenter/Glass$GProg;)V

    goto :goto_6

    .line 2538
    :cond_32
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsLive:Ljava/util/ArrayList;

    goto :goto_d

    .line 2542
    :cond_35
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->nextGroup:I

    const/4 v3, 0x4

    if-ge v1, v3, :cond_47

    .line 2543
    invoke-direct {p0}, Ldev/flexy/controlcenter/Glass;->buildGroup()Ldev/flexy/controlcenter/Glass$GSet;

    move-result-object v1

    .line 2544
    if-nez v1, :cond_42

    move-object v0, v2

    goto :goto_6

    .line 2545
    :cond_42
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v0, v1

    goto :goto_1d

    :cond_47
    move-object v0, v2

    .line 2547
    goto :goto_6
.end method

.method private nextLite()Ldev/flexy/controlcenter/Glass$Lite;
    .registers 3

    .prologue
    .line 1790
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->nextLite:I

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 1791
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    iget v1, p0, Ldev/flexy/controlcenter/Glass;->nextLite:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$Lite;

    .line 1798
    :goto_14
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->nextLite:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ldev/flexy/controlcenter/Glass;->nextLite:I

    .line 1799
    return-object v0

    .line 1792
    :cond_1b
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x60

    if-ge v0, v1, :cond_30

    .line 1793
    new-instance v0, Ldev/flexy/controlcenter/Glass$Lite;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Lite;-><init>()V

    .line 1794
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 1796
    :cond_30
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$Lite;

    goto :goto_14
.end method

.method private nextSlot()Ldev/flexy/controlcenter/Glass$Slot;
    .registers 3

    .prologue
    .line 1805
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->next:I

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1e

    .line 1806
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    iget v1, p0, Ldev/flexy/controlcenter/Glass;->next:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$Slot;

    .line 1813
    :goto_14
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->next:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ldev/flexy/controlcenter/Glass;->next:I

    .line 1814
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Glass;->bind(Ldev/flexy/controlcenter/Glass$Slot;)V

    .line 1815
    return-object v0

    .line 1807
    :cond_1e
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x60

    if-ge v0, v1, :cond_33

    .line 1808
    new-instance v0, Ldev/flexy/controlcenter/Glass$Slot;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Slot;-><init>()V

    .line 1809
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 1811
    :cond_33
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$Slot;

    goto :goto_14
.end method

.method private static premul(I[FI)V
    .registers 7

    .prologue
    const/high16 v3, 0x437f0000    # 255.0f

    .line 2407
    ushr-int/lit8 v0, p0, 0x18

    int-to-float v0, v0

    div-float/2addr v0, v3

    .line 2408
    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    div-float/2addr v1, v3

    mul-float/2addr v1, v0

    aput v1, p1, p2

    .line 2409
    add-int/lit8 v1, p2, 0x1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    div-float/2addr v2, v3

    mul-float/2addr v2, v0

    aput v2, p1, v1

    .line 2410
    add-int/lit8 v1, p2, 0x2

    and-int/lit16 v2, p0, 0xff

    int-to-float v2, v2

    div-float/2addr v2, v3

    mul-float/2addr v2, v0

    aput v2, p1, v1

    .line 2411
    add-int/lit8 v1, p2, 0x3

    aput v0, p1, v1

    .line 2412
    return-void
.end method

.method static prepareBackdrop(Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;
    .registers 20

    .prologue
    .line 2927
    .line 2928
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v2, v3, :cond_11

    .line 2929
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 2931
    :cond_11
    const/4 v2, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 2932
    const/4 v2, 0x1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int v3, v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v9

    move-object/from16 v2, p0

    .line 2935
    :goto_29
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    mul-int/lit8 v4, v5, 0x2

    if-le v3, v4, :cond_4b

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int/lit8 v4, v9, 0x2

    if-le v3, v4, :cond_4b

    .line 2936
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    const/4 v6, 0x1

    invoke-static {v2, v3, v4, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_29

    .line 2939
    :cond_4b
    const/4 v3, 0x1

    invoke-static {v2, v5, v9, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2940
    move-object/from16 v0, p0

    if-ne v2, v0, :cond_5d

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2941
    :cond_5d
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v3, v4, :cond_6b

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v3

    if-nez v3, :cond_72

    .line 2942
    :cond_6b
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2944
    :cond_72
    move/from16 v0, p1

    int-to-float v3, v0

    div-float v3, p2, v3

    .line 2946
    const/4 v4, 0x1

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    float-to-double v12, v3

    mul-double/2addr v10, v12

    float-to-double v12, v3

    mul-double/2addr v10, v12

    add-double/2addr v6, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v10

    double-to-float v3, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 2947
    mul-int v3, v5, v9

    new-array v3, v3, [I

    .line 2948
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 2949
    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v4

    new-array v15, v4, [I

    .line 2950
    const/4 v4, 0x0

    move/from16 v16, v4

    :goto_a8
    const/4 v4, 0x3

    move/from16 v0, v16

    if-ge v0, v4, :cond_cc

    .line 2951
    const/4 v4, 0x0

    :goto_ae
    if-ge v4, v9, :cond_bb

    mul-int v11, v4, v5

    const/4 v12, 0x1

    move-object v10, v3

    move v13, v5

    invoke-static/range {v10 .. v15}, Ldev/flexy/controlcenter/Glass;->box([IIIII[I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_ae

    .line 2952
    :cond_bb
    const/4 v4, 0x0

    :goto_bc
    if-ge v4, v5, :cond_c7

    move v6, v9

    move v7, v14

    move-object v8, v15

    invoke-static/range {v3 .. v8}, Ldev/flexy/controlcenter/Glass;->box([IIIII[I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_bc

    .line 2950
    :cond_c7
    add-int/lit8 v4, v16, 0x1

    move/from16 v16, v4

    goto :goto_a8

    .line 2954
    :cond_cc
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 2955
    return-object v2
.end method

.method private static rects(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;ZFFLandroid/graphics/Paint;)V
    .registers 13

    .prologue
    const/4 v5, 0x0

    .line 2130
    if-nez p3, :cond_19

    .line 2131
    iget v0, p1, Landroid/graphics/RectF;->left:F

    sub-float v1, v0, p5

    iget v0, p1, Landroid/graphics/RectF;->top:F

    sub-float v2, v0, p5

    iget v0, p1, Landroid/graphics/RectF;->right:F

    add-float v3, v0, p5

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    add-float v4, v0, p5

    move-object v0, p0

    move-object v5, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2145
    :goto_18
    return-void

    .line 2134
    :cond_19
    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr v0, p4

    add-float/2addr v0, p5

    .line 2135
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v2

    iget v2, p1, Landroid/graphics/RectF;->left:F

    iget v3, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 2136
    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, v3

    iget v3, p1, Landroid/graphics/RectF;->top:F

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 2137
    mul-float/2addr v1, v1

    mul-float/2addr v2, v2

    add-float/2addr v1, v2

    mul-float v2, p4, p4

    cmpg-float v1, v1, v2

    if-gez v1, :cond_74

    .line 2138
    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->left:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float/2addr v1, v0

    iget v2, p1, Landroid/graphics/RectF;->top:F

    iget v3, p2, Landroid/graphics/RectF;->top:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v2, v0

    iget v3, p1, Landroid/graphics/RectF;->right:F

    iget v4, p2, Landroid/graphics/RectF;->right:F

    .line 2139
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v3, v0

    iget v4, p1, Landroid/graphics/RectF;->bottom:F

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v4, v0

    move-object v0, p0

    move-object v5, p6

    .line 2138
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_18

    .line 2142
    :cond_74
    iget v0, p1, Landroid/graphics/RectF;->left:F

    sub-float v1, v0, p5

    iget v0, p1, Landroid/graphics/RectF;->top:F

    sub-float v2, v0, p5

    iget v0, p1, Landroid/graphics/RectF;->right:F

    add-float v3, v0, p5

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    add-float v4, v0, p5

    move-object v0, p0

    move-object v5, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2143
    iget v0, p2, Landroid/graphics/RectF;->left:F

    sub-float v1, v0, p5

    iget v0, p2, Landroid/graphics/RectF;->top:F

    sub-float v2, v0, p5

    iget v0, p2, Landroid/graphics/RectF;->right:F

    add-float v3, v0, p5

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    add-float v4, v0, p5

    move-object v0, p0

    move-object v5, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_18
.end method

.method static rubberBand(FF)F
    .registers 5

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 3183
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 3184
    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    div-float/2addr v0, p1

    add-float/2addr v0, v2

    div-float v0, v2, v0

    sub-float v0, v2, v0

    mul-float/2addr v0, p1

    .line 3185
    const/4 v1, 0x0

    cmpg-float v1, p0, v1

    if-gez v1, :cond_17

    neg-float v0, v0

    :cond_17
    return v0
.end method

.method private setGroupAdd(Ldev/flexy/controlcenter/Glass$GProg;IFIFLdev/flexy/controlcenter/Glass$Look;)V
    .registers 13

    .prologue
    .line 2610
    invoke-direct/range {p0 .. p5}, Ldev/flexy/controlcenter/Glass;->setGroupShape(Ldev/flexy/controlcenter/Glass$GProg;IFIF)V

    .line 2611
    const/4 v0, 0x3

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsColor:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2612
    const/4 v0, 0x4

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsTint:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2613
    const/4 v0, 0x5

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsGround:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2614
    const/4 v0, 0x6

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2615
    const/4 v0, 0x7

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2616
    const/16 v1, 0x8

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v0

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v0

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2617
    const/16 v1, 0x9

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->lightX:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->lightY:F

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    const/4 v5, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2618
    const/16 v1, 0xa

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v0

    iget v3, p6, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v0

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2619
    const/16 v1, 0xb

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v0

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v0

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2620
    const/16 v1, 0xc

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    int-to-float v2, v0

    iget v3, p6, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v0

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    iget v5, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v5, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2621
    return-void
.end method

.method private setGroupCapture(Ldev/flexy/controlcenter/Glass$GProg;IFIFLdev/flexy/controlcenter/Glass$Look;F)V
    .registers 15

    .prologue
    .line 2625
    invoke-direct/range {p0 .. p5}, Ldev/flexy/controlcenter/Glass;->setGroupShape(Ldev/flexy/controlcenter/Glass$GProg;IFIF)V

    .line 2626
    const/4 v0, 0x3

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsColor:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2627
    const/4 v0, 0x4

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsTint:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2628
    const/4 v0, 0x5

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2629
    const/4 v0, 0x6

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2630
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    .line 2631
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float v5, v1, v2

    .line 2632
    const/4 v1, 0x7

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    mul-float/2addr v2, v0

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    mul-float/2addr v3, v5

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->localTx:F

    iget v6, p0, Ldev/flexy/controlcenter/Glass;->viewX:F

    add-float/2addr v4, v6

    iget-object v6, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v6

    mul-float/2addr v4, v0

    iget v0, p0, Ldev/flexy/controlcenter/Glass;->localTy:F

    iget v6, p0, Ldev/flexy/controlcenter/Glass;->viewY:F

    add-float/2addr v0, v6

    iget-object v6, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v6

    mul-float/2addr v5, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2635
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->gsMinHalf:F

    .line 2636
    const/16 v1, 0x8

    iget v2, p6, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v3

    iget v3, p6, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    mul-float/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget v3, p6, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v4

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    mul-float/2addr v0, v4

    .line 2637
    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    move-object v0, p1

    .line 2636
    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2639
    const/16 v1, 0x9

    iget v2, p6, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    iget v3, p6, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    move-object v0, p1

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2640
    const/16 v1, 0xa

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v0

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v0

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2641
    const/16 v1, 0xb

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->lightX:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->lightY:F

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2642
    const/16 v1, 0xc

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v0

    iget v3, p6, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    iget v4, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v4, v0

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2643
    const/16 v1, 0xd

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v0

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v0

    iget v4, p6, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2644
    const/16 v1, 0xe

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v0

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v3, v0

    iget v0, p6, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    int-to-float v4, v0

    iget v5, p6, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2645
    return-void
.end method

.method private setGroupErase(Ldev/flexy/controlcenter/Glass$GProg;IFIF)V
    .registers 8

    .prologue
    .line 2605
    invoke-direct/range {p0 .. p5}, Ldev/flexy/controlcenter/Glass;->setGroupShape(Ldev/flexy/controlcenter/Glass$GProg;IFIF)V

    .line 2606
    const/4 v0, 0x3

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsErase:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2607
    return-void
.end method

.method private setGroupShape(Ldev/flexy/controlcenter/Glass$GProg;IFIF)V
    .registers 12

    .prologue
    .line 2599
    const/4 v0, 0x0

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2600
    const/4 v0, 0x1

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsShape:[F

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Glass$GProg;->set(I[F)V

    .line 2601
    const/4 v1, 0x2

    int-to-float v2, p2

    int-to-float v4, p4

    move-object v0, p1

    move v3, p3

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Glass$GProg;->set(IFFFF)V

    .line 2602
    return-void
.end method

.method private uniform(IF)V
    .registers 6

    .prologue
    .line 2848
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uV:[F

    .line 2849
    mul-int/lit8 v1, p1, 0x4

    .line 2850
    aget v2, v0, v1

    cmpl-float v2, v2, p2

    if-nez v2, :cond_b

    .line 2853
    :goto_a
    return-void

    .line 2851
    :cond_b
    aput p2, v0, v1

    .line 2852
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uShader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->uNames:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    goto :goto_a
.end method

.method private uniform(IFF)V
    .registers 7

    .prologue
    .line 2856
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uV:[F

    .line 2857
    mul-int/lit8 v1, p1, 0x4

    .line 2858
    aget v2, v0, v1

    cmpl-float v2, v2, p2

    if-nez v2, :cond_13

    add-int/lit8 v2, v1, 0x1

    aget v2, v0, v2

    cmpl-float v2, v2, p3

    if-nez v2, :cond_13

    .line 2862
    :goto_12
    return-void

    .line 2859
    :cond_13
    aput p2, v0, v1

    .line 2860
    add-int/lit8 v1, v1, 0x1

    aput p3, v0, v1

    .line 2861
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uShader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->uNames:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1, p2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    goto :goto_12
.end method

.method private uniform(IFFF)V
    .registers 8

    .prologue
    .line 2865
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uV:[F

    .line 2866
    mul-int/lit8 v1, p1, 0x4

    .line 2867
    aget v2, v0, v1

    cmpl-float v2, v2, p2

    if-nez v2, :cond_1b

    add-int/lit8 v2, v1, 0x1

    aget v2, v0, v2

    cmpl-float v2, v2, p3

    if-nez v2, :cond_1b

    add-int/lit8 v2, v1, 0x2

    aget v2, v0, v2

    cmpl-float v2, v2, p4

    if-nez v2, :cond_1b

    .line 2872
    :goto_1a
    return-void

    .line 2868
    :cond_1b
    aput p2, v0, v1

    .line 2869
    add-int/lit8 v2, v1, 0x1

    aput p3, v0, v2

    .line 2870
    add-int/lit8 v1, v1, 0x2

    aput p4, v0, v1

    .line 2871
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uShader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->uNames:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1, p2, p3, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    goto :goto_1a
.end method

.method private uniform(IFFFF)V
    .registers 12

    .prologue
    .line 2875
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uV:[F

    .line 2876
    mul-int/lit8 v1, p1, 0x4

    .line 2877
    aget v2, v0, v1

    cmpl-float v2, v2, p2

    if-nez v2, :cond_23

    add-int/lit8 v2, v1, 0x1

    aget v2, v0, v2

    cmpl-float v2, v2, p3

    if-nez v2, :cond_23

    add-int/lit8 v2, v1, 0x2

    aget v2, v0, v2

    cmpl-float v2, v2, p4

    if-nez v2, :cond_23

    add-int/lit8 v2, v1, 0x3

    aget v2, v0, v2

    cmpl-float v2, v2, p5

    if-nez v2, :cond_23

    .line 2883
    :goto_22
    return-void

    .line 2878
    :cond_23
    aput p2, v0, v1

    .line 2879
    add-int/lit8 v2, v1, 0x1

    aput p3, v0, v2

    .line 2880
    add-int/lit8 v2, v1, 0x2

    aput p4, v0, v2

    .line 2881
    add-int/lit8 v1, v1, 0x3

    aput p5, v0, v1

    .line 2882
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->uShader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->uNames:[Ljava/lang/String;

    aget-object v1, v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    goto :goto_22
.end method

.method private warmGroup(Ljava/util/ArrayList;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/Glass$GSet;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 2579
    iget-boolean v1, p0, Ldev/flexy/controlcenter/Glass;->groupOk:Z

    if-eqz v1, :cond_c

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_d

    .line 2587
    :cond_c
    :goto_c
    return v0

    .line 2580
    :cond_d
    invoke-direct {p0}, Ldev/flexy/controlcenter/Glass;->buildGroup()Ldev/flexy/controlcenter/Glass$GSet;

    move-result-object v1

    .line 2581
    if-eqz v1, :cond_c

    .line 2582
    iget-object v0, v1, Ldev/flexy/controlcenter/Glass$GSet;->erase:Ldev/flexy/controlcenter/Glass$GProg;

    if-nez v0, :cond_21

    .line 2583
    iget-object v0, v1, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Glass;->bindGroup(Ldev/flexy/controlcenter/Glass$GProg;)V

    .line 2584
    iget-object v0, v1, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Glass;->bindGroup(Ldev/flexy/controlcenter/Glass$GProg;)V

    .line 2586
    :cond_21
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2587
    const/4 v0, 0x1

    goto :goto_c
.end method


# virtual methods
.method backdrop()Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    .line 1756
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method beginFrame(Landroid/view/View;)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 1762
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->loc:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1763
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->loc:[I

    aget v0, v0, v2

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->viewX:F

    .line 1764
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->loc:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->viewY:F

    .line 1765
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->next:I

    .line 1766
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->nextLite:I

    .line 1767
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->nextGroup:I

    .line 1768
    return-void
.end method

.method clearBackdrop()V
    .registers 7

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 1610
    invoke-static {}, Ldev/flexy/controlcenter/Glass;->grey()Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v4, v4, v5, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p0, v0, v1, v3}, Ldev/flexy/controlcenter/Glass;->setBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Bitmap;)V

    .line 1611
    iput-boolean v2, p0, Ldev/flexy/controlcenter/Glass;->real:Z

    .line 1612
    iput-object v3, p0, Ldev/flexy/controlcenter/Glass;->luma:Ldev/flexy/controlcenter/Glass$Luma;

    .line 1613
    iput-object v3, p0, Ldev/flexy/controlcenter/Glass;->lumaFrom:Ldev/flexy/controlcenter/Glass$Luma;

    move v1, v2

    .line 1614
    :goto_18
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_2f

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$Slot;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Glass;->bind(Ldev/flexy/controlcenter/Glass$Slot;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_18

    .line 1615
    :cond_2f
    :goto_2f
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsCapture:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_4c

    .line 1616
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsCapture:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$GSet;

    .line 1617
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/Glass;->bindGroup(Ldev/flexy/controlcenter/Glass$GProg;)V

    .line 1618
    iget-object v0, v0, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Glass;->bindGroup(Ldev/flexy/controlcenter/Glass$GProg;)V

    .line 1615
    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    .line 1620
    :cond_4c
    return-void
.end method

.method clearEdgeBackdrop()V
    .registers 2

    # 3.71
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->clearEdge(Ldev/flexy/controlcenter/Glass;)V

    .prologue
    .line 1729
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeShader:Landroid/graphics/BitmapShader;

    if-nez v0, :cond_5

    .line 1733
    :goto_4
    return-void

    .line 1730
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeShader:Landroid/graphics/BitmapShader;

    .line 1731
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->edgeStrength:F

    .line 1732
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->edgeVersion:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->edgeVersion:I

    goto :goto_4
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    .registers 20

    # 2.94: glass transparency and the iOS 27 edge (GlassLook)
    invoke-static {p2}, Ldev/flexy/controlcenter/GlassLook;->adjust(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object p2

    # 3.71: Glass by Owegv draws the material when it is active
    invoke-static/range {p0 .. p7}, Ldev/flexy/controlcenter/OwegvGlass;->draw(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)Z

    move-result v0

    if-eqz v0, :owegv_off

    return-void

    :owegv_off

    .prologue
    .line 1875
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v10, p6

    move-object/from16 v11, p7

    invoke-direct/range {v0 .. v11}, Ldev/flexy/controlcenter/Glass;->drawShapes(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V

    .line 1876
    return-void
.end method

.method drawGroup(Landroid/graphics/Canvas;FZ)I
    .registers 28

    .prologue
    .line 2424
    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/Glass;->gsN:I

    .line 2425
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput v1, v0, Ldev/flexy/controlcenter/Glass;->gsN:I

    .line 2426
    move-object/from16 v0, p0

    iget-object v0, v0, Ldev/flexy/controlcenter/Glass;->gsLook:Ldev/flexy/controlcenter/Glass$Look;

    move-object/from16 v17, v0

    .line 2427
    const/4 v1, 0x2

    if-lt v3, v1, :cond_14

    if-nez v17, :cond_16

    :cond_14
    const/4 v1, -0x1

    .line 2515
    :goto_15
    return v1

    .line 2428
    :cond_16
    const/4 v2, 0x0

    .line 2429
    const/4 v1, 0x0

    move v6, v2

    :goto_19
    if-ge v1, v3, :cond_29

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsOpacity:[F

    aget v2, v2, v1

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-int/lit8 v1, v1, 0x1

    move v6, v2

    goto :goto_19

    .line 2430
    :cond_29
    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v22

    .line 2431
    if-gtz v22, :cond_34

    const/4 v1, -0x1

    goto :goto_15

    .line 2432
    :cond_34
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/Glass;->nextGroupSet()Ldev/flexy/controlcenter/Glass$GSet;

    move-result-object v23

    .line 2433
    if-nez v23, :cond_3c

    const/4 v1, -0x1

    goto :goto_15

    .line 2434
    :cond_3c
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/Glass;->nextGroup:I

    add-int/lit8 v20, v1, -0x1

    .line 2436
    mul-int/lit8 v1, v3, 0x4

    :goto_44
    const/16 v2, 0x14

    if-ge v1, v2, :cond_83

    .line 2437
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2438
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsShape:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2439
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsColor:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2440
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsTint:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2441
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsGround:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2442
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2443
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2444
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsErase:[F

    const/4 v4, 0x0

    aput v4, v2, v1

    .line 2436
    add-int/lit8 v1, v1, 0x1

    goto :goto_44

    .line 2447
    :cond_83
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-eqz v1, :cond_c2

    const/4 v1, 0x1

    .line 2448
    :goto_8a
    const/4 v5, 0x0

    .line 2449
    const/4 v2, 0x0

    move v4, v2

    move v11, v5

    :goto_8e
    if-ge v4, v3, :cond_c8

    .line 2450
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsOpacity:[F

    aget v2, v2, v4

    div-float v5, v2, v6

    .line 2451
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    mul-int/lit8 v8, v4, 0x4

    if-eqz v1, :cond_c4

    const/4 v2, 0x3

    :goto_a1
    add-int/2addr v2, v8

    aput v5, v7, v2

    .line 2452
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass;->gsEraseOwn:[F

    aget v2, v2, v4

    mul-float/2addr v2, v5

    .line 2453
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/Glass;->gsErase:[F

    mul-int/lit8 v7, v4, 0x4

    aput v2, v5, v7

    .line 2454
    const v5, 0x3b03126f    # 0.002f

    cmpl-float v2, v2, v5

    if-lez v2, :cond_c6

    const/4 v2, 0x1

    :goto_bb
    or-int v5, v11, v2

    .line 2449
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    move v11, v5

    goto :goto_8e

    .line 2447
    :cond_c2
    const/4 v1, 0x0

    goto :goto_8a

    .line 2451
    :cond_c4
    const/4 v2, 0x2

    goto :goto_a1

    .line 2454
    :cond_c6
    const/4 v2, 0x0

    goto :goto_bb

    .line 2456
    :cond_c8
    const/high16 v2, 0x3f400000    # 0.75f

    const v4, 0x3e8f5c29    # 0.28f

    mul-float v4, v4, p2

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 2457
    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/Glass;->gsTop:I

    .line 2458
    if-eqz p3, :cond_169

    if-ltz v5, :cond_169

    const/4 v2, 0x1

    move/from16 v19, v2

    .line 2460
    :goto_de
    move-object/from16 v0, v17

    iget v2, v0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v2, v6

    const/4 v6, 0x0

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v6, 0x40000000    # 2.0f

    add-float/2addr v2, v6

    .line 2461
    move-object/from16 v0, v17

    iget v6, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_116

    .line 2462
    const/high16 v6, 0x40200000    # 2.5f

    move-object/from16 v0, v17

    iget v7, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    mul-float/2addr v6, v7

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v6, v7

    move-object/from16 v0, v17

    iget v7, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    add-float/2addr v6, v7

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 2464
    :cond_116
    const/high16 v6, 0x3e800000    # 0.25f

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/Glass;->gsKMax:F

    mul-float/2addr v6, v7

    add-float v12, v2, v6

    .line 2465
    const v10, 0x7f7fffff    # Float.MAX_VALUE

    .line 2466
    const v8, 0x7f7fffff    # Float.MAX_VALUE

    .line 2467
    const v7, -0x800001

    .line 2468
    const v6, -0x800001

    .line 2469
    const/4 v2, 0x0

    move v9, v7

    :goto_12d
    if-ge v2, v3, :cond_16e

    .line 2470
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    mul-int/lit8 v13, v2, 0x4

    aget v7, v7, v13

    invoke-static {v10, v7}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 2471
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    mul-int/lit8 v13, v2, 0x4

    add-int/lit8 v13, v13, 0x1

    aget v7, v7, v13

    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 2472
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    mul-int/lit8 v13, v2, 0x4

    add-int/lit8 v13, v13, 0x2

    aget v7, v7, v13

    invoke-static {v9, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 2473
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    mul-int/lit8 v13, v2, 0x4

    add-int/lit8 v13, v13, 0x3

    aget v9, v9, v13

    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 2469
    add-int/lit8 v2, v2, 0x1

    move v9, v7

    goto :goto_12d

    .line 2458
    :cond_169
    const/4 v2, 0x0

    move/from16 v19, v2

    goto/16 :goto_de

    .line 2475
    :cond_16e
    sub-float v7, v10, v12

    .line 2476
    sub-float/2addr v8, v12

    .line 2477
    add-float/2addr v9, v12

    .line 2478
    add-float v10, v6, v12

    .line 2479
    if-eqz v19, :cond_236

    const/high16 v2, 0x437f0000    # 255.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/Glass;->gsOpacity:[F

    aget v6, v6, v5

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v21, v2

    .line 2480
    :goto_185
    if-eqz v1, :cond_23b

    .line 2481
    if-eqz v11, :cond_1a9

    .line 2482
    move-object/from16 v0, v23

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$GSet;->erase:Ldev/flexy/controlcenter/Glass$GProg;

    const/4 v6, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/Glass;->setGroupErase(Ldev/flexy/controlcenter/Glass$GProg;IFIF)V

    .line 2483
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->erase:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move/from16 v0, v22

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2484
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->erase:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v11, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2486
    :cond_1a9
    move-object/from16 v0, v23

    iget-object v12, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    const/16 v16, 0x0

    move-object/from16 v11, p0

    move v13, v3

    move v14, v4

    move v15, v5

    invoke-direct/range {v11 .. v17}, Ldev/flexy/controlcenter/Glass;->setGroupAdd(Ldev/flexy/controlcenter/Glass$GProg;IFIFLdev/flexy/controlcenter/Glass$Look;)V

    .line 2487
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move/from16 v0, v22

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2488
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v11, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2489
    if-eqz v19, :cond_1fd

    .line 2490
    move-object/from16 v0, v23

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverErase:Ldev/flexy/controlcenter/Glass$GProg;

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/Glass;->setGroupErase(Ldev/flexy/controlcenter/Glass$GProg;IFIF)V

    .line 2491
    move-object/from16 v0, v23

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v1, p0

    move-object/from16 v7, v17

    invoke-direct/range {v1 .. v7}, Ldev/flexy/controlcenter/Glass;->setGroupAdd(Ldev/flexy/controlcenter/Glass$GProg;IFIFLdev/flexy/controlcenter/Glass$Look;)V

    .line 2492
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverErase:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move/from16 v0, v21

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2493
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move/from16 v0, v21

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2509
    :cond_1fd
    :goto_1fd
    if-eqz v19, :cond_2ae

    if-lez v21, :cond_2ae

    const/4 v1, 0x1

    :goto_202
    move-object/from16 v0, v23

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverOn:Z

    .line 2510
    move-object/from16 v0, v23

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverOn:Z

    if-eqz v1, :cond_232

    .line 2511
    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v1, v4

    .line 2512
    move-object/from16 v0, v23

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverRect:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/Glass;->gsTopBox:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v1

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/Glass;->gsTopBox:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v1

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/Glass;->gsTopBox:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v1

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/Glass;->gsTopBox:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v6

    invoke-virtual {v2, v3, v4, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_232
    move/from16 v1, v20

    .line 2515
    goto/16 :goto_15

    .line 2479
    :cond_236
    const/4 v2, 0x0

    move/from16 v21, v2

    goto/16 :goto_185

    .line 2496
    :cond_23b
    move-object/from16 v0, v17

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    move/from16 v18, v0

    .line 2497
    move-object/from16 v0, v17

    iget v1, v0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_26c

    .line 2498
    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/Glass;->groupLuminance(I)F

    move-result v1

    .line 2499
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_26c

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1}, Ldev/flexy/controlcenter/Glass;->adaptGain(F)F

    move-result v1

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v1, v6

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, v17

    iget v11, v0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    invoke-static {v6, v11}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v1, v6

    add-float/2addr v1, v2

    mul-float v18, v18, v1

    .line 2501
    :cond_26c
    move-object/from16 v0, v23

    iget-object v12, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    const/16 v16, 0x0

    move-object/from16 v11, p0

    move v13, v3

    move v14, v4

    move v15, v5

    invoke-direct/range {v11 .. v18}, Ldev/flexy/controlcenter/Glass;->setGroupCapture(Ldev/flexy/controlcenter/Glass$GProg;IFIFLdev/flexy/controlcenter/Glass$Look;F)V

    .line 2502
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move/from16 v0, v22

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2503
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->main:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v11, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 2504
    if-eqz v19, :cond_1fd

    .line 2505
    move-object/from16 v0, v23

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v1, p0

    move-object/from16 v7, v17

    move/from16 v8, v18

    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/Glass;->setGroupCapture(Ldev/flexy/controlcenter/Glass$GProg;IFIFLdev/flexy/controlcenter/Glass$Look;F)V

    .line 2506
    move-object/from16 v0, v23

    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    move/from16 v0, v21

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    goto/16 :goto_1fd

    .line 2509
    :cond_2ae
    const/4 v1, 0x0

    goto/16 :goto_202
.end method

.method drawGroupCover(Landroid/graphics/Canvas;I)V
    .registers 6

    .prologue
    .line 2525
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-nez v0, :cond_f

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsCapture:Ljava/util/ArrayList;

    .line 2526
    :goto_6
    if-ltz p2, :cond_e

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p2, v1, :cond_12

    .line 2533
    :cond_e
    :goto_e
    return-void

    .line 2525
    :cond_f
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsLive:Ljava/util/ArrayList;

    goto :goto_6

    .line 2527
    :cond_12
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Glass$GSet;

    .line 2528
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverOn:Z

    if-eqz v1, :cond_e

    .line 2529
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverOn:Z

    .line 2530
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverRect:Landroid/graphics/RectF;

    .line 2531
    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverErase:Ldev/flexy/controlcenter/Glass$GProg;

    if-eqz v2, :cond_2c

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$GSet;->coverErase:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v2, v2, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2532
    :cond_2c
    iget-object v0, v0, Ldev/flexy/controlcenter/Glass$GSet;->cover:Ldev/flexy/controlcenter/Glass$GProg;

    iget-object v0, v0, Ldev/flexy/controlcenter/Glass$GProg;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_e
.end method

.method drawMerged(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V
    .registers 13

    # 2.94: glass transparency and the iOS 27 edge (GlassLook)
    invoke-static {p2}, Ldev/flexy/controlcenter/GlassLook;->adjust(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object p2

    # 3.71: Glass by Owegv draws the material when it is active
    invoke-static/range {p0 .. p11}, Ldev/flexy/controlcenter/OwegvGlass;->drawMerged(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)Z

    move-result v0

    if-eqz v0, :owegv_off

    return-void

    :owegv_off

    .prologue
    .line 1889
    invoke-direct/range {p0 .. p11}, Ldev/flexy/controlcenter/Glass;->drawShapes(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V

    .line 1890
    return-void
.end method

.method drawPage(Landroid/graphics/Canvas;F)V
    .registers 4

    .prologue
    .line 1849
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, v0}, Ldev/flexy/controlcenter/Glass;->drawPage(Landroid/graphics/Canvas;FF)V

    .line 1850
    return-void
.end method

.method drawPage(Landroid/graphics/Canvas;FF)V
    .registers 9

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    .line 1854
    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_8

    .line 1866
    :goto_7
    return-void

    .line 1855
    :cond_8
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->pagePaint:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    invoke-static {v3, p3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1856
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->pageDim:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_32

    .line 1857
    iput p2, p0, Ldev/flexy/controlcenter/Glass;->pageDim:F

    .line 1858
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 1859
    invoke-virtual {v0, p2, p2, p2, v3}, Landroid/graphics/ColorMatrix;->setScale(FFFF)V

    .line 1860
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->pagePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v2, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1862
    :cond_32
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Ldev/flexy/controlcenter/Glass;->viewX:F

    sub-float/2addr v0, v1

    .line 1863
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->viewY:F

    sub-float/2addr v1, v2

    .line 1864
    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->dst:Landroid/graphics/RectF;

    iget-object v3, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    add-float/2addr v3, v0

    iget-object v4, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    add-float/2addr v4, v1

    invoke-virtual {v2, v0, v1, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1865
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->dst:Landroid/graphics/RectF;

    iget-object v3, p0, Ldev/flexy/controlcenter/Glass;->pagePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_7
.end method

.method drawSliderFill(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V
    .registers 11

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    .line 2908
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 2909
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->capsule:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    .line 2910
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->capsule:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, p2, v0, v0, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 2911
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->level:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 2912
    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    const/4 v1, 0x0

    invoke-static {v5, p3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v1, v2

    sub-float v2, v0, v1

    .line 2913
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->level:Landroid/graphics/Path;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v5

    iget v3, p2, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v5

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v4, v5

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 2914
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->level:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->capsule:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 2915
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->level:Landroid/graphics/Path;

    invoke-virtual {p1, v0, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2916
    return-void
.end method

.method eraseOf(Ldev/flexy/controlcenter/Glass$Look;)F
    .registers 7

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 1589
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_9

    .line 1593
    :cond_8
    :goto_8
    return v0

    .line 1590
    :cond_9
    iget v2, p1, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1591
    iget-boolean v3, p1, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    if-nez v3, :cond_1b

    iget v3, p0, Ldev/flexy/controlcenter/Glass;->cover:I

    if-nez v3, :cond_1d

    :cond_1b
    move v0, v2

    goto :goto_8

    .line 1592
    :cond_1d
    iget v3, p0, Ldev/flexy/controlcenter/Glass;->cover:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2f

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Glass;->fillOf(Ldev/flexy/controlcenter/Glass$Look;)F

    move-result v2

    const v3, 0x3f7eb852    # 0.995f

    cmpl-float v2, v2, v3

    if-gez v2, :cond_8

    move v0, v1

    goto :goto_8

    .line 1593
    :cond_2f
    cmpg-float v2, v2, v0

    if-lez v2, :cond_8

    move v0, v1

    goto :goto_8
.end method

.method fillOf(Ldev/flexy/controlcenter/Glass$Look;)F
    .registers 7

    .prologue
    const/high16 v4, 0x437f0000    # 255.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1898
    .line 1899
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_32

    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    ushr-int/lit8 v0, v0, 0x18

    int-to-float v0, v0

    div-float/2addr v0, v4

    sub-float v0, v1, v0

    mul-float/2addr v0, v1

    .line 1900
    :goto_12
    const v2, 0x3f4ccccd    # 0.8f

    iget v3, p1, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    ushr-int/lit8 v3, v3, 0x18

    int-to-float v3, v3

    mul-float/2addr v2, v3

    div-float/2addr v2, v4

    sub-float v2, v1, v2

    mul-float/2addr v2, v0

    .line 1901
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz v0, :cond_2f

    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    :goto_25
    ushr-int/lit8 v0, v0, 0x18

    int-to-float v0, v0

    div-float/2addr v0, v4

    sub-float v0, v1, v0

    mul-float/2addr v0, v2

    .line 1902
    sub-float v0, v1, v0

    return v0

    .line 1901
    :cond_2f
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    goto :goto_25

    :cond_32
    move v0, v1

    goto :goto_12
.end method

.method groupAdd(Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;Z)Z
    .registers 17

    # 3.71: no batched group while Glass by Owegv draws; the caller draws each shape
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->active(Ldev/flexy/controlcenter/Glass;)Z

    move-result v0

    if-eqz v0, :owegv_off

    const/4 v0, 0x0

    return v0

    :owegv_off

    # 2.94: glass transparency and the iOS 27 edge (GlassLook)
    invoke-static {p1}, Ldev/flexy/controlcenter/GlassLook;->adjust(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object p1

    .prologue
    .line 2341
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->gsN:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_7

    if-nez p1, :cond_9

    :cond_7
    const/4 v0, 0x0

    .line 2396
    :goto_8
    return v0

    .line 2342
    :cond_9
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 2343
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 2344
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-lez v2, :cond_1b

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-gtz v2, :cond_1d

    :cond_1b
    const/4 v0, 0x0

    goto :goto_8

    .line 2345
    :cond_1d
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->gsN:I

    .line 2346
    mul-int/lit8 v3, v2, 0x4

    .line 2347
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    .line 2348
    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    invoke-static {v0, v1, p3, p4, v5}, Ldev/flexy/controlcenter/Capsule;->corner(FFFZ[F)V

    .line 2349
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    iget v1, p2, Landroid/graphics/RectF;->left:F

    aput v1, v0, v3

    .line 2350
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    add-int/lit8 v1, v3, 0x1

    iget v5, p2, Landroid/graphics/RectF;->top:F

    aput v5, v0, v1

    .line 2351
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    add-int/lit8 v1, v3, 0x2

    iget v5, p2, Landroid/graphics/RectF;->right:F

    aput v5, v0, v1

    .line 2352
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsBox:[F

    add-int/lit8 v1, v3, 0x3

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    aput v5, v0, v1

    .line 2353
    if-nez v2, :cond_112

    const/4 v0, 0x0

    .line 2354
    :goto_4e
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsShape:[F

    iget-object v5, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    aput v5, v1, v3

    .line 2355
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsShape:[F

    add-int/lit8 v5, v3, 0x1

    iget-object v6, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v7, 0x1

    aget v6, v6, v7

    aput v6, v1, v5

    .line 2356
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsShape:[F

    add-int/lit8 v5, v3, 0x2

    iget-object v6, p0, Ldev/flexy/controlcenter/Glass;->cornerA:[F

    const/4 v7, 0x2

    aget v6, v6, v7

    aput v6, v1, v5

    .line 2357
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsShape:[F

    add-int/lit8 v5, v3, 0x3

    aput v0, v1, v5

    .line 2358
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->gsKMax:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsKMax:F

    .line 2359
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->gsMinHalf:F

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsMinHalf:F

    .line 2360
    if-eqz p7, :cond_11a

    iget-object v0, p7, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v1, 0x3a03126f    # 5.0E-4f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_11a

    .line 2361
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    invoke-virtual {p7}, Ldev/flexy/controlcenter/Glass$Press;->highlightX()F

    move-result v1

    aput v1, v0, v3

    .line 2362
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    add-int/lit8 v1, v3, 0x1

    invoke-virtual {p7}, Ldev/flexy/controlcenter/Glass$Press;->highlightY()F

    move-result v5

    aput v5, v0, v1

    .line 2363
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    add-int/lit8 v1, v3, 0x2

    iget-object v5, p7, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    aput v5, v0, v1

    .line 2364
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    add-int/lit8 v1, v3, 0x3

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v5, v4

    aput v5, v0, v1

    .line 2371
    :goto_b5
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsOpacity:[F

    const/4 v1, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, p6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v0, v2

    .line 2372
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsTint:[F

    invoke-static {v0, v1, v3}, Ldev/flexy/controlcenter/Glass;->premul(I[FI)V

    .line 2373
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-nez v0, :cond_136

    .line 2374
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsColor:[F

    invoke-static {v0, v1, v3}, Ldev/flexy/controlcenter/Glass;->premul(I[FI)V

    .line 2375
    const/4 v0, 0x0

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsGround:[F

    invoke-static {v0, v1, v3}, Ldev/flexy/controlcenter/Glass;->premul(I[FI)V

    .line 2376
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    iget v1, p1, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    aput v1, v0, v3

    .line 2377
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    add-int/lit8 v1, v3, 0x1

    iget v4, p1, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    aput v4, v0, v1

    .line 2378
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    add-int/lit8 v1, v3, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v0, v1

    .line 2379
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    add-int/lit8 v1, v3, 0x3

    const/4 v3, 0x0

    aput v3, v0, v1

    .line 2380
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsEraseOwn:[F

    const/4 v1, 0x0

    aput v1, v0, v2

    .line 2390
    :goto_fe
    if-eqz p8, :cond_107

    .line 2391
    iput v2, p0, Ldev/flexy/controlcenter/Glass;->gsTop:I

    .line 2392
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsTopBox:Landroid/graphics/RectF;

    invoke-virtual {v0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 2394
    :cond_107
    if-nez v2, :cond_10b

    iput-object p1, p0, Ldev/flexy/controlcenter/Glass;->gsLook:Ldev/flexy/controlcenter/Glass$Look;

    .line 2395
    :cond_10b
    add-int/lit8 v0, v2, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsN:I

    .line 2396
    const/4 v0, 0x1

    goto/16 :goto_8

    .line 2353
    :cond_112
    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0, p5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto/16 :goto_4e

    .line 2366
    :cond_11a
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    const/4 v1, 0x0

    aput v1, v0, v3

    .line 2367
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    add-int/lit8 v1, v3, 0x1

    const/4 v5, 0x0

    aput v5, v0, v1

    .line 2368
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    add-int/lit8 v1, v3, 0x2

    const/4 v5, 0x0

    aput v5, v0, v1

    .line 2369
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsPress:[F

    add-int/lit8 v1, v3, 0x3

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v0, v1

    goto :goto_b5

    .line 2382
    :cond_136
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz v0, :cond_18f

    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    :goto_13c
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsColor:[F

    invoke-static {v0, v1, v3}, Ldev/flexy/controlcenter/Glass;->premul(I[FI)V

    .line 2383
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_192

    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    :goto_148
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsGround:[F

    invoke-static {v0, v1, v3}, Ldev/flexy/controlcenter/Glass;->premul(I[FI)V

    .line 2384
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    iget v1, p1, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    aput v1, v0, v3

    .line 2385
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    add-int/lit8 v5, v3, 0x1

    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v6, 0x2

    if-ne v0, v6, :cond_194

    const/high16 v0, 0x3f000000    # 0.5f

    iget v6, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    mul-float/2addr v0, v6

    :goto_161
    aput v0, v1, v5

    .line 2386
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    add-int/lit8 v1, v3, 0x2

    const/high16 v5, 0x3f800000    # 1.0f

    iget v6, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeWidth:F

    iget v7, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    mul-float/2addr v6, v7

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v4, v7

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v0, v1

    .line 2387
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsFx:[F

    add-int/lit8 v1, v3, 0x3

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v0, v1

    .line 2388
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->gsEraseOwn:[F

    if-eqz p8, :cond_197

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/Glass;->eraseCovering(Ldev/flexy/controlcenter/Glass$Look;)F

    move-result v0

    :goto_18b
    aput v0, v1, v2

    goto/16 :goto_fe

    .line 2382
    :cond_18f
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    goto :goto_13c

    .line 2383
    :cond_192
    const/4 v0, 0x0

    goto :goto_148

    .line 2385
    :cond_194
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    goto :goto_161

    .line 2388
    :cond_197
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Glass;->eraseOf(Ldev/flexy/controlcenter/Glass$Look;)F

    move-result v0

    goto :goto_18b
.end method

.method groupBegin()V
    .registers 2

    .prologue
    .line 2323
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsN:I

    .line 2324
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsTop:I

    .line 2325
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsKMax:F

    .line 2326
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->gsMinHalf:F

    .line 2327
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->gsLook:Ldev/flexy/controlcenter/Glass$Look;

    .line 2328
    return-void
.end method

.method groupFailed(Ljava/lang/Throwable;)V
    .registers 3

    .prologue
    .line 2562
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->groupOk:Z

    if-eqz v0, :cond_9

    const-string v0, "glass: a group failed (joined controls drawn alone)"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2563
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->groupOk:Z

    .line 2564
    return-void
.end method

.method groupReady()Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2306
    iget-boolean v2, p0, Ldev/flexy/controlcenter/Glass;->groupOk:Z

    if-nez v2, :cond_8

    move v0, v1

    .line 2308
    :cond_7
    :goto_7
    return v0

    .line 2307
    :cond_8
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-nez v2, :cond_16

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->groupsCapture:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    move v0, v1

    goto :goto_7

    .line 2308
    :cond_16
    iget-boolean v2, p0, Ldev/flexy/controlcenter/Glass;->nativeOk:Z

    if-eqz v2, :cond_22

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->groupsLive:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_22
    move v0, v1

    goto :goto_7
.end method

.method hasBackdrop()Z
    .registers 2

    .prologue
    .line 1645
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->real:Z

    return v0
.end method

.method hasEdgeBackdrop()Z
    .registers 2

    .prologue
    .line 1737
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method mark()J
    .registers 7

    .prologue
    .line 1772
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->nextLite:I

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    iget v2, p0, Ldev/flexy/controlcenter/Glass;->next:I

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method nativeReady()Z
    .registers 2

    .prologue
    .line 1569
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->nativeOk:Z

    return v0
.end method

.method prewarm(I)Z
    .registers 5

    .prologue
    const/16 v2, 0x60

    const/4 v0, 0x1

    .line 1629
    iget v1, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-eqz v1, :cond_2b

    .line 1631
    iget-boolean v1, p0, Ldev/flexy/controlcenter/Glass;->nativeOk:Z

    if-nez v1, :cond_d

    const/4 v0, 0x0

    .line 1640
    :goto_c
    return v0

    .line 1632
    :cond_d
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-lt v1, v2, :cond_20

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsLive:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Glass;->warmGroup(Ljava/util/ArrayList;)Z

    move-result v0

    goto :goto_c

    .line 1633
    :cond_20
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    new-instance v2, Ldev/flexy/controlcenter/Glass$Lite;

    invoke-direct {v2}, Ldev/flexy/controlcenter/Glass$Lite;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 1636
    :cond_2b
    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-lt v1, v2, :cond_3e

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->groupsCapture:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Glass;->warmGroup(Ljava/util/ArrayList;)Z

    move-result v0

    goto :goto_c

    .line 1637
    :cond_3e
    new-instance v1, Ldev/flexy/controlcenter/Glass$Slot;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Glass$Slot;-><init>()V

    .line 1638
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/Glass;->bind(Ldev/flexy/controlcenter/Glass$Slot;)V

    .line 1639
    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c
.end method

.method seek(J)V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 1783
    long-to-int v0, p1

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->slots:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->next:I

    .line 1784
    const/16 v0, 0x20

    ushr-long v0, p1, v0

    long-to-int v0, v0

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->lites:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->nextLite:I

    .line 1785
    return-void
.end method

.method setBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .registers 4

    .prologue
    .line 1657
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Ldev/flexy/controlcenter/Glass;->setBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Bitmap;)V

    .line 1658
    return-void
.end method

.method setBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Bitmap;)V
    .registers 6

    .prologue
    .line 1665
    iput-object p1, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    .line 1666
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->real:Z

    .line 1667
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1668
    invoke-static {p1}, Ldev/flexy/controlcenter/Glass;->linear(Landroid/graphics/Bitmap;)Landroid/graphics/BitmapShader;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->bdShader:Landroid/graphics/BitmapShader;

    .line 1670
    if-eqz p3, :cond_3b

    .line 1669
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_3b

    .line 1670
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ne v0, v1, :cond_3b

    invoke-static {p3}, Ldev/flexy/controlcenter/Glass;->linear(Landroid/graphics/Bitmap;)Landroid/graphics/BitmapShader;

    move-result-object v0

    :goto_2a
    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    .line 1671
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    if-nez v0, :cond_34

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    .line 1672
    :cond_34
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    .line 1673
    return-void

    .line 1670
    :cond_3b
    const/4 v0, 0x0

    goto :goto_2a
.end method

.method setCover(I)V
    .registers 2

    .prologue
    .line 1580
    iput p1, p0, Ldev/flexy/controlcenter/Glass;->cover:I

    .line 1581
    return-void
.end method

.method setEdgeBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .registers 4

    # 3.71: OwegvGlass keeps the edge bitmap
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/OwegvGlass;->edge(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .prologue
    .line 1716
    if-nez p1, :cond_6

    .line 1717
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Glass;->clearEdgeBackdrop()V

    .line 1725
    :goto_5
    return-void

    .line 1720
    :cond_6
    invoke-static {p1}, Ldev/flexy/controlcenter/Glass;->linear(Landroid/graphics/Bitmap;)Landroid/graphics/BitmapShader;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeShader:Landroid/graphics/BitmapShader;

    .line 1721
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->edgeOnScreen:Landroid/graphics/RectF;

    invoke-virtual {v0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1722
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->edgeW:I

    .line 1723
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->edgeH:I

    .line 1724
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->edgeVersion:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->edgeVersion:I

    goto :goto_5
.end method

.method setEdgeStrength(F)V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 1746
    cmpg-float v2, p1, v0

    if-gez v2, :cond_b

    move p1, v0

    :cond_8
    :goto_8
    iput p1, p0, Ldev/flexy/controlcenter/Glass;->edgeStrength:F

    .line 1747
    return-void

    .line 1746
    :cond_b
    cmpl-float v0, p1, v1

    if-lez v0, :cond_8

    move p1, v1

    goto :goto_8
.end method

.method setFade(F)V
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1677
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    if-nez v0, :cond_1d

    move v0, v1

    :goto_7
    iput v0, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    .line 1678
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mixT:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1c

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_1c

    .line 1679
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/Glass;->fromShader:Landroid/graphics/BitmapShader;

    .line 1680
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->bdVersion:I

    .line 1682
    :cond_1c
    return-void

    .line 1677
    :cond_1d
    const/4 v0, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_7
.end method

.method setLightAngle(F)V
    .registers 6

    .prologue
    .line 1834
    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 1835
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    iput v2, p0, Ldev/flexy/controlcenter/Glass;->lightX:F

    .line 1836
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->lightY:F

    .line 1837
    return-void
.end method

.method setLocalTransform(FFFF)V
    .registers 5

    .prologue
    .line 1823
    iput p1, p0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    .line 1824
    iput p2, p0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    .line 1825
    iput p3, p0, Ldev/flexy/controlcenter/Glass;->localTx:F

    .line 1826
    iput p4, p0, Ldev/flexy/controlcenter/Glass;->localTy:F

    .line 1827
    return-void
.end method

.method setLuma(Ldev/flexy/controlcenter/Glass$Luma;Ldev/flexy/controlcenter/Glass$Luma;)V
    .registers 3

    .prologue
    .line 1689
    iput-object p1, p0, Ldev/flexy/controlcenter/Glass;->luma:Ldev/flexy/controlcenter/Glass$Luma;

    .line 1690
    iput-object p2, p0, Ldev/flexy/controlcenter/Glass;->lumaFrom:Ldev/flexy/controlcenter/Glass$Luma;

    .line 1691
    return-void
.end method

.method setMode(I)V
    .registers 2

    .prologue
    .line 1564
    iput p1, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    .line 1565
    return-void
.end method

.method setPointScale(F)V
    .registers 2

    .prologue
    .line 1649
    iput p1, p0, Ldev/flexy/controlcenter/Glass;->pt:F

    .line 1650
    return-void
.end method

.method setUnderlay(Landroid/graphics/RectF;IFF)V
    .registers 7

    .prologue
    const v1, 0x3a83126f    # 0.001f

    .line 1912
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->under:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1913
    iput p2, p0, Ldev/flexy/controlcenter/Glass;->underColor:I

    .line 1914
    invoke-static {v1, p3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->underSx:F

    .line 1915
    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass;->underSy:F

    .line 1916
    return-void
.end method

.method skip()V
    .registers 2

    .prologue
    .line 2317
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->nativeOk:Z

    if-eqz v0, :cond_c

    invoke-direct {p0}, Ldev/flexy/controlcenter/Glass;->nextLite()Ldev/flexy/controlcenter/Glass$Lite;

    .line 2319
    :goto_b
    return-void

    .line 2318
    :cond_c
    invoke-direct {p0}, Ldev/flexy/controlcenter/Glass;->nextSlot()Ldev/flexy/controlcenter/Glass$Slot;

    goto :goto_b
.end method
