Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436015;
	b=fEQmusjmLfO9cK+7ruEBT9Wjl3tNEdRyIRy8od0v973sesZC2q5rOOlXrgom9PGTcwKa
	 6EosfWe4rRe5euA2yUjQezU1tIlHcUcg0ut9+nrNNscE7jEnLeeg8bSmimy4VFMcXU/HI
	 cPIN6ybp2yrJ+m1wO0e7qUs26sAh4V8r+vWlfL2wQ7J9IeM/YFTZTwK+fYZnmR8LZw56x
	 4GTy/EM+ZAmFn0eRtFWfdzBBsaIjan+PzkSI/6wy9vx2bCmAmI7Nmba92bTDcqVvQsHLp
	 DwZl6trTNag4PXyoxlmt3g4qrW/5Kf3UYKRSRyp6CQyrbrLfaAhFMqF7KMLedFiRzuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
	b=AdrA0Xjkj5ntnmyZRVG2YgHcAUQuXvc3m5NQBC+eQ8aig8LV+Cf9fj21Bs0TyCzAXWA+
	 SwP2TwIdutJ77qDjNbgKamVEy+gRMT/dxpHCFv1o50t/u511SAE+KXZ18b2XW/OR/7SGx
	 pZ79uawfV+7C0KN75tM7/hdwzborduOyuA/3K/72iXT4ZHoojsZz5BMZQ5nZT7bIq0nPW
	 8vSXErP9/iOew4a2Wovf5/7rrs6nRuanyY8q088hE/jqrwgWj/Z6kblgp0mBfQHImqDqw
	 UVGx89M7rL82hcnxIjOuT6LZP6Wf3E1OUziPUxgnju6mckagL1Hi0hwbrSGqWtuJHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA43606A32F
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso132754f8f.1
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=G5nIaOfc9tCFnFW8WsVo1/hxIjfVevGKxQOwQ6sbtdR/T2lJ1YIWa50rKkodz/G/DB
         xZLTWs8rXq9kida+YnrKDQN7NNhhyJuIIp9Uz1WhCrt9/48MGilht5CT4cy5KE2A77SQ
         neUdasyBRJlu1X7t6e7livdWJOkChx2YKlaG8kiD618vXOkuFSLxu5ZIZuZbA0KZmnRE
         UUw+VvDmUwO1OiiVO2YojDR2+IQgCIOrHXiXfkmIBl0osT6biASShcyvev2A8qIqyj5z
         CqNbB8p7G59REA9SG+WJriJHiTZQPaLShgi49mYVB98g9y8IeBGaLAl1LivtMbz4m8Jz
         /X5w==
X-Forwarded-Encrypted: i=1; AL+hErEtefjyh+8H/7k9L6Nxp/nAxOa+h+FLaWwUIvXn7ICsA1OXYfpMzO19EcQ9g5jEQfnLq/8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHO+Wqb3X6/78GlPWhDXBMyGG9/HZQfqT7hV3RMNGkT1UcJDgI5
	EhSfHyb8PhcYvXhdbTnch13PHyOp/9fBJcBXMEEC3h3zgJ2IYU/213t6
X-Gm-Gg: AZFdTZfHFKFji8j8k8c7ueLlJWbpJNR6hibK7KaoGsSm5Bt6uxTecxXz3HZjVBXoHwJ
	cNcAiYNJ+NeiK1GwWWzqZp+W0xXzQyqN/2zr1Sq65uf6lw17eTjjKVpPMadH1XPupFF1y9a2bHI
	clDmVsEOFmL7boVdYgraTsAnubAlgUPVNOIoWI6r+WxJ7PrA5zfG1EvrrAOKQsym6cYqFIa+/TX
	Bo6v3ieyFm3guNLnU6FqbARy4LVDyIV8R3J0hVAxnpQAHsJ/pQ8Pot5gyMiuFtOmnbtQbB+n9up
	Fr6/IxWsWvCobJmb3td23cGNuTDbOqio2w3Zv+6Lhgx0UfB6HzAKZon4qI4N9wv57mILu3QI6bO
	KMbv4FKjyXplngJCrNbjtK5qp/5nPaRS3iaPQX1hf/uf8JsdIdlpKzBcEzXE8D2JSKU9ELkZW1I
	dS9srWlnEopMH/41bsd0jkwkDc4Iw2PzphMV3HIByNVdmr2FTha1VkE4Ru5dOBv2DfEqnRQNusj
	L0uKhiPOtcCLwFW9soD8mgKR7+C68p7LdQqpj41tploHMSyqosJQmIwIUq3mSjk81K9lc0aovcj
	bgY/lYyW6kDVcUl4p3+f+nmKaFDCIRO2RXOIRh5Z+lICGuEoNNUp9G/i4jcBTmDp2urS+20+a6A
	gbPmch07+SRVLxrwF0jzKSBGGV2udj5572eBSVS2Sl+hW5g==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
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
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas
