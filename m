Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156274;
	b=N/AP9f1b1Gdlbppaya4vonY47PwiG6qc5+hnEwnRvNn3nF2VhPtYgLqiuvNkCKgFzUMB
	 RQ+7za26eHwgZGET7l39uEZI5LIntliUoIXxr3up8Kgy/QHTX5DDxz/ETxN+01IliPAYh
	 DVto/xHRCc3l41gQlhl/R2xsYsinodNkcc0LNuu71s1wnWXeFbm5paKpKrv4KjABKhe9f
	 DxYlog1qGVKfjTTgi43MFJi0ic8FNgFSHMwmfEDqUiHzaVOoSEAlpIq0HhMETswMue9d2
	 et7E2cJAWAvVrVgy0SKCc6IJIDxlotDiTO1xzi+34nt+GlXLERZlYvfOgu2+08JnPzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156274;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
	b=XeWirCTX1GR69pXekk7j/wuiMq8T2Sw+2+cNHikvBxVL0CTyj8NmGqoWCnCcOpH7YQno
	 cCTVKro/qSjzfW9wfviYs/vXmEm38yPRqwLqCC56ZT8JypvwKHXtw1GvfR4Sm5abf7qmn
	 7xd/PBg6hGpHdznzBRiLy+gTBqiVQiAzD1hE7AfARupJtFyO3b/9XF68RORxFK9ORP6xB
	 wpUGQUXFFdKTajZhRzJcD5nrrWt+Wq0rAMrPKU+hRJx1lCIPKQIH8IWzdsNotcz7oENR4
	 v6ucks0+wn5CUSB1OQvUKDl57FCHGAp+2B6PFbXGs2/zNt/w1xt83VxCiLQcDWKEG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976CD60A3806
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976CD60A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7772135e9.0
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=fuewSIXKFtrYZe3JAKNiW6J1US5/LokInTYY+83EYWT2LegI/mAYuVf3qzKuyYgDe/
         5gljb2LJSDRyGckIU4MrplOLU/QqdmADqJGzsmp44Q92oiMDCOm+pq4/rGDDgrW0p9F+
         Fs01keHcA2CrQdj2sH678rpMZ/LLf0FBH+LIMOLMdFJwYuoWbEEIm1pfSK1YmsO/g9mo
         yq1mEZ6kyuejI2ezr8xY0JTghEi+yahEw7rwJRDDl/cJB21VyGvYo4706v4B0UpQW7AB
         FaHLHkMT1jsCUu2p4gW4V7JG+MBflRi/35U+v1lH7P+9HIvw+lw1hFPINmPAARoKxUD5
         2xnA==
X-Forwarded-Encrypted: i=1; AL+hErGHIiUJzao9798mX2cU/2i9fieAhzBlHAfEY/OlRRc12elQqAa6Eo7UC4uE7dvekYf3J88=@lists.linux.dev
X-Gm-Message-State: APuU4Z/RG8+sS8X3V/0McVrl0ddoY/zxKkzWBIqRmoJhYjSwq6eQPGe5
	vyV17Krn5yvwnuugIFfU+uFl8/e052CJuK+7+K2CCF4lo4LYbDlq6p8s
X-Gm-Gg: AZFdTZd9jWUy2ddeYixsfkMrK5hbfOLbPT9jZvZ9a60tyUA+cTZIG/iSmPjJp7b7cuo
	yh1yF2NwO0rBTcI3eviIDFKpPZWtqwJSgEStVK0yaMqZ1EW2dqLfdgZvxKv2hcwnHdQ+nV/eLNl
	thXRT8SEDBeWep1ZVX+axveCZhB3vVvOkjkcWRbCyzAxGQ4Ke+Bm1a7RrwVw7yBFuJjr9yLcNny
	Lt10ZpOMJjKcqpwrZWlAluSu3miNa8PyiArxLwLEB2YkieV8u5lTGV80aobIDKpLSiSFx6MkoiJ
	7tla2lIn9UpbiB/BlP5yNwkWULFFvTAe4jNOG2CHbqYjjESnDRRmZprDw7+2jz10Jjq0M63d4Xw
	ZdAHm/PGUEMk4gPmsjMsFmOhaQReBfJBPBGLeFr1UyIt/26xgINtDZDXPBjBb3+Bg3EL2Lf+eC3
	2ICHkRf1lHkB3G/Wqp7IrHr5/CWnYVhG6xBySJ6UPj9jxN1o6hIWc2eGoDhY2rhE30HdyBQcM4N
	1Ya8C7ZEUSq0Kh7GfRKJo6Hx7N5+Sy+BMUk/aF+shN5ZW2FoJ9M2YOqzPEFEeSK9+aLNmfhWQu2
	eSwqZGkfIlRrojvPgSO4U8cV0fyqSRRusgwVf1qR1YJsPlWIU/2AJmoEe2pae2w0RNoySja2G9H
	4+cz1CO6SjCe5iBG7Yw+r7hfIdYXUM46PkehPNc5uEMnK6A==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1

