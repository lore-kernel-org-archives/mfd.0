Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156288;
	b=HNyHS3DvqWSZZrcZGOZtJo7j9AMhPNZ2d8SSRaFNo+GFo7xoIv+eWRCNOi0mxFjR7K8x
	 m3kK1eVwUglkv/w7nm2muXO9vFVGl2IBriPb7gUcysDrZN61cmYjGS+fWdi7JDlbGZfiH
	 ymd5MaNW9FDZ2AUWoJS4SnQ8wMuSI2REruI2M30Yj40AJT/VKxfZ/CPFEJX22i/kX1Jci
	 mUOUx46OVw7Neotc91Cqw+45DVnfNv48GkMOOI5uCjKcMwOSoFCQIUdRUiEteGDh+9RQL
	 9sSxg9jo+ah6g4y6dDKeals5k+MNeX9Bi4PvCKu0hWnafoNL+TIfbp79OBeD4G59/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156288;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
	b=nhsLbvjthFzRLhhFaj6onH81V1nxpJMUBGyMvJrmpJasAiNA+edmcszxFAVTx2AujGP/
	 tNNeQKw5toycTibLMvNCgT2W8sLdhx3y9ltuvwCxwqwpoNoKld6T2ifoxHkJKVjA2HLFm
	 OowDaInSWv1Vtq1guOtzBarnXq4b9ikEQEslBXn04q3OFZ6/hwh1/hP6Fj8Vu7A8B3k3y
	 qlyFOoeWI6UdwmPy8vBc6JhUyD+zB69QklMon23zLQO6VKOeb0O29758InyD8VJIpQjGW
	 UOJexg5z3ml37WF8wxEfiZIk5MEOBfCQ2/VJSX/L3Bm0kkCaatG+2ADqJKzztnezJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C20360A2611
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C20360A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7773185e9.0
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=Rxbg0+SLTr+6otn/BSWLz9yP0xb+nPwKmIAKmftkzDrje3W+ieQsTv1uH+Nsg953t3
         qZTP25uXuFBFtc6NZcFN+fz05Lpua2VIc3zFazxYCZh3VVF287k6/1d0ig5o+xbYMblU
         L7ftm33UExr1htui1GrzYZvK1eM0W4yLMgLledzaBldxayx3th/Ja5Vx1hdZPI7GufhP
         IzLUVAeseVVn14r3s1H+nYTViOq9bm12zNFaqtIbGy0qQIYeA30WzVRBI8GJAurV7v/O
         43hrc5xWR+D5Spf9P7tQM0T/mdt8bqoRFMWF/WMPtQRAAXXKTQIxdKGRIhGm/USHK9dp
         C3pg==
X-Forwarded-Encrypted: i=1; AL+hErGShl5Vabjlj/MOOnLu0VHCueK/5eOhfeOLp5Ly3iDpTA8vaZpKg9+4II3E4eSF7Sc6Oak=@lists.linux.dev
X-Gm-Message-State: APuU4Z/EAbBxy7iPB6MCbrw0ue4bA/ftejtNqNsCaM8MHZuAy2w+M+cm
	h8fffk4JloIWQyxa7yEnT7/P75EeJYCmByNdELYtsSHeAyxlsAGrNPP6
X-Gm-Gg: AZFdTZdg3FjgIOcetFqR5j9MgBwQs47QjmPftu36Zo/Ni5OUYB6o4WcGwmGGyPcNQa0
	CSxtR19QOsbMgu4wZ8QDyraZwCtpJk19eDmtTJhIXnf901yWGuOQV1dcPaBFU37HLX1QOZ6/Imo
	RgPNM2DC4yAbkR3zgu4TVQfemBMMBtYTUI9Em8Wm4mp0vqYl/IvPgoq5VKZqM8DAokl1Rv/eImw
	8oMU8IuuK2A5zKx04/m08gmK5eSMCAvQBzr/5N5+F+6BGirMtQuxkvTs9r0biCaARcySjr1pEwJ
	rtkCB2iptDEk0iqYCV4vPNxpnQBwHdbvS+fvsgR4um2FBYguK3Bpn2SQB2n/DAFA4Tq83N20akr
	GqIYgyArRjk194WxEx0VhV4TFNvZ5vIZU+JI8+UNxE80PURHDCwvjedpkIKz6CVzcjSfWlCOH7T
	XLMcLC/Oz7FJKdUTyPdzlcmH1CYA7ejlE3tKd74avNqzkIAo7y0p4YZLbFlBECjsuTjKlPke0hl
	vTTyyxkEvjBUX+JLSHO1XOZ11numt7Jrbivz0hmQtqk85cZSGUHg21zicSJ4oI8qvR/deFpYrqv
	xi21DvNxFUbwB4Dgmoi6ZlFAdKutNjdv6E+B3aDeMMBD8NHJDSrVh76qGLN0h5eMbDkrJ/vdZlB
	XGbX/MFP1VofatkXtGhrDvLkB
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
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
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1

