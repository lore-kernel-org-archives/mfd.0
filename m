Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156276;
	b=AOqpLB6bHcmrUumpI0RHikGMnvN58cTZUD/ip9TxzP4lgJnPDbu4SpcAPoKehNibswyM
	 pcVj9h+L4s99ct+V3Dx7RzdagQMQX4tAdj5VCnlKgRjCuKh0BSLWh+e3fZJeudYTxEaSu
	 kXdu4+X1E4VZv371G7HZ++3gyQoPJziFNU4ccf4Csupt07Du8MJbDrB1SbTyqUN9ETmrx
	 wSyOIgeKmv4er96WAi5NK+DMudphWvb2gZ6o/vJU+IoKryUZzETpTvaZXFHKBOC6hjU4d
	 LbYyPFrvjNveJg9BO2ibSufi1fsJ1knOleeKUwjxibQRNJ64Th0/D5p3Hejr/mv2Lbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156276;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
	b=ycVafJ8ZqeriElH43vsdsC6xu7grru3KBU7C4JSa7GdrwFXMaMgoK30P/+dIU3cisVZJ
	 nKzj4EvxhgtJrcYZVBKMxj1W/fu9ggHOyI/b1Ixwzc4XxjEcw8v6KaITlaO6BDRpUTvE+
	 jVP6IVzJX/nAqrhyMoblQyfkmcMIwAyI1Z+fnYB5MNDrWVTAFVOYmbzZPX/71m5G4vsSr
	 maZgRA0KWVKT0E8236ojNwvc2GsW8rIMn071+Ab78WScrT4w7kkRVLzfF+GJJNVUi4nVc
	 Wyh+Ku/11/hZBVSFkhl+kQ13m66QmWFtT1gU18M8oojXX3omna1ZfPgIgd22sojthcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94F860A3823
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94F860A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354795e9.0
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=OLpr0LXGCs+EGmJ3mQaC1nNu28PlBQ5y4rrakzI2NH0KjZOYD/01j81xwVqGs0x4oG
         heBU92JkUaR1YMSmrr7qjBKeq6Ncwzhs/wnlOqD7NFcKDr9dgDSY+wP2Bi58P3lxow/h
         vvx6s/+WxM3wAy9OsKgBMFvF8kUBL7YtBFj817ASe5ToJchG+v21BPy57fJOd85/oMF6
         8rINkH/NE/i4KNclHGtknsBcLEbXu4RPI9nE5kAlYyCrOhsLohsYR0aBDoBhC+agLQvt
         Pg970RAcZsnLbBDlDGpHiWpI3g5T0D1EJk8Hj9YlDOi3fB+av3Ja7P7NHs69oyyEyfH3
         nKgg==
X-Forwarded-Encrypted: i=1; AL+hErF24WmXd/Ll/GS3IEdS9dUZve9l/XktTUpbyo2ZyJo8bLMzqjl/SckizIQxqn/Ub7h4ksw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/dvkrSmO0b6/s2NfmJn+i3vcIOlc6L9uhER36r4kx5vqJHMANv
	znav0NnQlK3NsFNc+PpHaxH+BQidh4LQ5pHwbTDeXJbDSzPPtZDaqQjH
X-Gm-Gg: AZFdTZcbphvQlbbdc3Dl5RQ9iSxoFKmFdLiO7TGN/WTykQovjjlsw1v+4z5RIheAw+Y
	Mu6upRbLLxGWJM5OGWoYYdNGKHaLHwBQodYfYbRncagZphEZLxJI6oe+Kv0Q0180E0IN1mvDPYL
	gk/EJ6+GWZjJcyiWMM6+l1YvsyVuQTDl1AAMLHPK46sB1BwJHP6vVruAURMKgCYUz+1T9sg2v7n
	gJbqvy6FBJKFjeqFPBZHCSjwTDDKYeV0z6XsHRt8S2kMO1d/AOchi/bTGFefrfkfScKQ1NwGx25
	CtXRfcpfEjJD1ZIAy5Klznkst40qSYgzRwC7T+3bAFWWOUTDqvciHzcE2VQmCs5hlB0YsG//ojy
	Lb0sGCsWDi/R5qM0HO+bW/CxWCIgRt6mZzHF30msfq8o4xVJV8fTnIDgBvduXjX5UtH61zCpXu2
	eT6cMhskoLYCMhOOPp7Ypi8cGbbf4nuVpWuntx06fPuUdafVlfBZroCK7saiAEtL8OYSy5ydnTM
	XiXd7P4PQTaux1mLVdBRrFzlt1bJ0G8dKMjXhnVXz4dvX3WgD1k1/eacoEgKJ05sk6v1sDgiH+D
	Sz35Les1RQFlUj6T5zsgAfnDpUaTafAgZijkDgWkJ62yp8BnibQDmWz0FkNtJv+yRcmJPhl8WZ+
	Ge01P4Xv/Dx5nDvoNi2Ixyhav
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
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
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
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

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1

