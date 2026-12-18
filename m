Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611999;
	b=uNOZIiYZkvaF2g8snJNP8cPxJmmBZyjX1TeK2/oBsbDAlL1xXZMnXM+EbJLe0248uAyj
	 J81uGyewWK+h+5poE/ufRcoo8bH8tPJq8Wx0xPS+ykv3E5Xt27wXXtj+mFe6xmNW1Ul8M
	 ANclcIc3EDnSaIR7JxzopVjIMEhXOYHHoNrLnuiJaCkKkcD3rqDPAe2gYVRA+JghzGBAY
	 RbGd6WuNaPicKydvZbr1MQqyuZdh9Tp04ZozTMGpbB2rcWrZBFpYk2pZLZnno83jq0KY1
	 6I27ZazIEvzaJZiRxCVT7mpKzOHcjFiir7+T328ERyvkalRpO+sDDXuPuOo7aHc0sKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
	b=BKyKH1XM4hJcNUNeYDvmaNIZpyAUVpqFdNsCpUHTKmZeQ7csRFWnLIfZ1EO2l35FVVwK
	 CIOEEIh4faLLE8e3HjXVgWwW1JZlouzlRFqI9nLMf9YNNJfKsnL6I2C1GAher8DENB8SA
	 3qFCb15wVwRQk7cWGC2rqYqwa9mZ32oDwoaS/DWH7tSKoT2wUgo3pZOkuk/+ig0ootphD
	 YVfAhG27rtl06vT2to4EmSj1HMx8nlHjcOmhTg9rNjYdJqasT7BaWx19DF2CYNqm3fGJh
	 m6+IKvK59/S7YH6rdY60xPbgY+iWH6xH8f0Jgx8IUvEnXx1xDzQANKahETIKKtHYyJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HsOAZOs8;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9E960A263D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9E960A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=HsOAZOs8
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559e9bf774so303023966b.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611998; x=1798216798; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=HsOAZOs8MTkb/unPqf2s9ISAJYDwskgXfFD9ZgCwgvlS2/YzA9mh8ZM6kc4agN+3Mo
         dwFU05V6GZyY8SfCbJ1fo3CebHfC52hnnDGORsKxtutI7KoyDTG0qeHoeh8iYAHORMuD
         UBb1w6LbDcxTQXsxOkULEMK1XxrxHxJG4dERv+0wa+1FB8I6nSgl+cYocRhc3BsH8KxX
         0GA2qj0/KE1DJMH4wp9fnNIwH99/+arVFanMvruC/ENF10QnREW4QvFxQPbfVvPi7mk7
         QIFRUZc3K55FnknRwODkFTEdSujuneI+nTif7v4kvWop0BXVKSn1a4FJWgxBxxj+MYZy
         FReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611998; x=1798216798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=Uv2QWMBfm2AbYmej0WVzWv1/c+Qn/GxPhXGeNH2NWj+JKIDlRg8DkFSUGKnrjndbKr
         nehL5aH7pFNhBnKyg1wbauRKZk4fA4FlP7aG7YsejhG2nRfC+84tWFCiynYg0+LCA9LX
         Q55zI7SgT9YBuU4eX3qKrtrcrMhjntmqnY5i3RDPGWpBlnLXfzDw8eBLtYO9E44qq8Zm
         u57ofkya3pefuZsiyAf5U+YVNuT+58aVwTwwcJxq6qenUnXju+k5r7JAP1D+ltVEN4JC
         48XPy9J0/QMK0GVLQDwWQNYi9JFtDFIML875xaTkRw86fGGu6U53jQh9FFOSlaYo3xZp
         5BhQ==
X-Forwarded-Encrypted: i=1; AL+hErGB3YvZt1tWkY3GQmB2ZA/WsDNU9rlpysFm5fC3Vt5TLxi0DiIn5QmwefLXLLsU3Iz6se8=@lists.linux.dev
X-Gm-Message-State: AB4q+uG2Bful/QHNj8yNV704PTp7NTCTctTRe7J/TvEj7l8Yce3XHFmp
	fLfGIdBaQ4ixP4iQyIbAf/o09nuuNi9YTA65Je3PNwDvD2H7V1qk6HGznI2SQ/rw2XQ=
X-Gm-Gg: AZFdTZe7yHTpZm2v5bF4LzYJ7uONAjGJtDbjhp457Pz5hoaRpa/k7OuDYidN3+Qkwxk
	PYOzkNvCXluIQCWLu74F866CLZtdp/RLJyx1+YyX9ScA/gLqKCb7fgBWCrx0eO6nSBgfulYksAz
	bjM71LAxVTo8U+injys0VitxR0lnBHTKhGSjcrt4wOW8JcWQMT/wGOqQkM+rrk8bJkf3vPbfaay
	e9ECkciUEqWeyAUBeY6j4ppfhKgjBb3mrr7BUb0zsJmxRz10+RoJ4TaMxOTlwlmG7XSa128GT14
	GKuhzjyTRv072ZUf20uWZocszCcsSOrNLbbPYtyslwPfjqXjwuCfst4zxqWYo1pamwvSv02fIzb
	Ug9tTF4NkXMbUG23rI3POY1d+vFjvUIlnw193m+34viUnkYDUpy7NqW4LsKDeujNaPitvr1s1b6
	B5FotD4ICGTIXKfnsBLLE73uzfqIf8JsoGcxgHIe1DEu9yDqVXGDxGj4Rxa6RoFg84nZ8mTmgfY
	HyKDz141rZceQYkdtz/xgS9+nYm/DVUC03pU4U0FJiuNBthaD1s1nf4sOdjHXjoNImHrsmfRKja
	ghpvZu3hkeTbDhDuNNC9vroFZQZXUqzrBiVSwj0hgagptPZ8IuHpehiVjIDP5ozGXtg9YnkvydW
	qW9YsRbgAoFwS2++Xxl9BkLDwxGLE
X-Received: by 2002:a17:907:9624:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c56a356b625mr473095566b.17.1797611998003;
        Fri, 18 Dec 2026 08:39:58 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:57 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:46 +0100
Subject: [PATCH 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM bridge
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=740;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=MHfM2pO6WfAvVVaXukpgds8K4hj8Z9/KKyfitRzX2v8=;
 b=kv5ynzZ8AtzxFoBz2NgQtZuVTfqDMx9nrzbPzwfCj6N9Y2RUrCV/Nr9lYdTYlGD1HnXFm+QGY
 OwXxPOy1pe3DkYecw1tax8WqsPlbkAalBxtgssntyP3EMvA36cQTr3k
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5b96c852b4d9 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m

-- 
2.56.1

