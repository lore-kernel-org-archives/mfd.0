Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156268;
	b=Q8MWAQRjbAG2PuLYlMPDb5nYrj6iPTH866YgnSlvB26pXfRkoo8L3J8QRCWwR4kjCoSA
	 iOT/KpfIWS6RNii0sEyhmQFUozarvTtrUCLNsZqNBbtLB+8rJDwkugMlMpFo5kh0/YrCj
	 ERCnRQ2/zpOmI0xYx9SIMZQj+uaYoap9WB9ml1ZwRW343hxpbyXrQiPHQYSsxWObt+Sko
	 jMEPnowNFjkwiLy1Gnr+hgzAWLbQviiqIcejWL5G4nyQbdAklpAn6XqxX812l7WaRxfJi
	 AqJ0PrlHsrFa8LHVtDLDE0lB5rfUVyhBC0rp8PWY8NUZQrHWD9pVlRwQJynYQo4JDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156268;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
	b=ylA9seyqOKCJnOD8Az5XuLxmvlm4xDrsQl+hTcHUM3TxrZ4ihZMOIBxMQESJFh0kZ7sr
	 ziULXhE6off/mZLMn8p3CNK2XhJFFpQzz1Xq6najrSBArHUbgJ9VvWr4W350zonYxzGty
	 /hCli3cA954k17w8dp6q+I7xXWRx+54A08vXXaQIgC0wqTVifkWmysYFIuBPZD2F3mcxF
	 bploI/S5FbXhGTYiZiapdoHi7eNTo8lTybY4H2AQwKgfp93NWHtT3F8WFR+WPoS/vIT+P
	 yCb1E0w0wQCF1NgmOYPWiwAJ36GJTAcmvfQxyUA8RsXVaWbGwt1J9gcT1GTZdadWkdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4946F606A33F
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4946F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so200935e9.1
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=KpGAQ7bv1HyNDs52G9P9nR6tBnULdYsNMr0KRvpf1+6pVYOSCNUUfJnxo4IZozelTh
         onfKer4qFjUa3k9Xqib+y64GrZfCZnIXuoS7MXvgHQnWzJHLlBHgA0skY7bdG2gsk8Yx
         YFQQCPSVggjDlqAhN3d0ZyqVNS3ffUGyxuv0ZR4XQbofuC0Q4vmZ9d7tMaYCIMwxp/Xb
         Ft6M6xWInq3nRYSgtqs/TbYMaCuhBucvS15MJcD8xKHQ62IttchNIUHFbwyJRM5++RUU
         bGWLKhm/wfNF/bKW5pm5sLE55GnTZPEPO1ZNEM2NGqaphc3M5lVjCWztrPXFfb1U54EZ
         h8nw==
X-Forwarded-Encrypted: i=1; AL+hErGyXZbCLw3EuKylngNZLzrcQcQsFvitc/Ow6AMpbFwbJjgfLtBimj+m3sAITpO++9jvQ9o=@lists.linux.dev
X-Gm-Message-State: APuU4Z8tibs2X4DfKMkRTdS73I0CNedCevSENIIJ4Z/7Gf4wbq6YUl3Y
	k3lL+FtZTGtlHCRYfxOgg4jdqMLxX9KHgHbInT3jk5JpFFk8ojy+Kj7K
X-Gm-Gg: AZFdTZfmLnXrkT6k/L89AaL17mqXSqdnyWMANqMCNakzWya33EXd4MBr20lSIOJSwco
	xvpJ9LNYAdxQDmPxyr/aRjyU9NRsuky9us8aT/9Y05DldGBaLBi2dwHWRjFPgJ5+8kPnfuBjCG/
	xuttIvxzERgcOQzBXPYDHJc/x9VanVBT3ZJUHXTboueJ2ZIc37Cpmh2OXd2idQP7aoBUUJ3bSEl
	3NpxgorSkA7zILQumerdfGanGMTlmYDLtDWGw8OR4twUnSA8GR+aO5GM1TAgcQo9FMHPyPOuP6h
	ehGWDslL+234gQ3ZA8wx9mEKCj3t0BH3TLbuFzH34n2pI6gfDxVkN81wUY9aD6c6X6UkbywjiZY
	pd+joGL55pxAYx5XDB6yKeEbqD4BBgjlc6dAmVLKf4Evb6qdJOYxhFL2rQ6A4cKrwWJmzdpEZJ9
	zV4UuUScgttMHc8SZnKPBkPJdWI5lwXX5fZaEOxaeKBmR7XaXvfXjEO+yjrHFAHkQXsEXCHQC+A
	nGLrv463jQTMSW8MaA1ZQK+e187ZRXHR1/Z6hhLJ0HN7CHyTnDdz4hmt8DOMJMsBJq+DhMG6Q02
	bw9qyrbPbzCqhxE1lJfMp6MO6Z3vCtSESf2OC3sn9KqM8kLPk2KQMyn+4wZTGoKL4kSy+qPt5LO
	Z9jg/kGyS7AR99vXl91dyq2eQ
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1

