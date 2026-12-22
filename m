Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=XqY+r7VPSROOc5yx4lSxxVcn4vFrtDgrgr3qfxyPCwk8vyRljdRDQF09tCdbx+X8w7yK
	 a7JU/FjCs5bztvTY1hsZk+xqTC/KLFVAyClKyB2YcJsDDAnBCNt698+gehVMbZnttzlDK
	 MwCPPMK5f7Pxg04K5dl/uw6zal8BkgjTFNPlP0OpPc6x+ieILtT06lNSE+vEBq1XKnvIw
	 D5SO1+KA5Vr/WdQ2n+5UkEgXW60A3KzbIwD0I5O7fTDt43rkmF+SA/hLJcTGidgc34i2O
	 3snzZRgFa01ZbX6FiQ+vPhJ3s9UzE3Lm7fhW0r9f3dnantYB5tqfI5ku96ZQlBqTtLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
	b=lBgonrTqzikzlZd3ko3Hn7+84Y0QcZqyDKpijrSOfB63ZvP8HSmz1ova0GmNnduyyoxH
	 mz9OLwc4hCCkmWfcZH6N9jtrmv23Irh/2PKT14+2BZeOg+qkh7jf5N0q/0tYuW1EEQbI1
	 NRR7h7pbGpn66jiE1YsUWYXU2pVHjCrzD8A/WMaw4AEnfFDTTkif752WSBygMhyKXA0RX
	 TzkDxldy0ENkWWkvFjMOpKPalVqiCkyGG9Tk1aBnhEmizhDjgDjYC//s661T7qTvNrX9F
	 1+CngXu9TqZ9BjoAa8ZTvFoHwf7CRuv29pHD26Lc3CxhHi+I9fE5bNWp53y0za+1J+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=LZixi99N;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE0D606A688
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE0D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=LZixi99N
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so136427166b.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949944; x=1798554744; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=LZixi99NUMYMgG0JLJVAP54sCgL9k/fLSHfQsqfvRk2KLOmmRjXvh7+6WBeWxnGqN9
         IEBhH+XhFelQqqH+bNZrsZUyq7RGxkChmjGNCIQWLFBXG29W2mewkWwoTuQmpPGM0WB+
         PsOFIdmHmaxIgAOsylPETN/N3557/nUjH3t4mQZce9unEI6xKqe2DeZXafF0szYpbgho
         pGBqr+32yn2KGjbi9amcTPdoRSETbDAPsi8zYXRWLdkYF+hM0dXtqmtCIwSbyvgO++Pt
         BnFz5odD3k0Y7rkaMFWDnPNUA02q3523/dzYoFeUDjx0D5Z6xBXQD0uHBvFbp6gHB9pN
         bhkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949944; x=1798554744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=LnVQBCG75fCD4PzsvupJwHHBqDGE79oSPjtvBEzbdW7ECESIX3/p2G1tNnrBxghcep
         y2B8ITgy1Gt2uO8ju8vdVZ2pHtpOTBFh/kTWCJQRYnGKWealOPaOftU3y5mLGAWWWUwx
         armVIKaRhBeZZEn9sUGZHFxxXcKhPP3h2VWN/T+AF1U9sJbfadvfpZdhr3CXIFp6+PSw
         xBUJ/k4GPV5I76o7rJ+k+eUjHAy5MjV69RyR9Esv2UhvkGU2WULtk97Cw59s0jgOvyVs
         y0k8Ef7QCh5EXvJhfFyAffDqCFDuSFPq+gEcIr7Mp9dHdv++wMUoZiBF07wBMO6gMdtG
         lvhg==
X-Forwarded-Encrypted: i=1; AL+hErG98EFG5tNR9sKCOfmshJsCVyVbh56SPmu1voyLmT+NInoWliL1zxoy+wi6816rWVzipk8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEVX9pv8n5Ic5U2rZaSPhgiQNk+y8dbKbxqzjxzvLxpTOpSSkRq
	AiV9rLTgvfApc16b2gho6Tk3oTT7Zka84o6rq5oto8dwjHgCPBNwNbE28Lfj9dcr3aw=
X-Gm-Gg: AZFdTZcPmlI6juxQunqzY695C260TzueDqtP2ADlo6wRAPu7a9JXa0+pCA380ubgA3V
	gTtJ4MtZIjuOIP2xZULs6er9fVAseuBOi44ySEPUcwg8yhzATf9W5iISHinPWyn0yvCDyEs+xqU
	SrgRjwoM/hIfMbZaimDYgoTEljXxbTR4K4TOQJD44Nyo71lbdYbOpUytdmsMHeVPdE0+Ih7Z241
	YKYzrgTcKQohI9y8k7A5Z1rbvaD2u9qpXBLm2ryz9CdGxzg7KEnVMafx6O6nnQNjreTcb2ugT0e
	k/KNIi3HcUOe+rYD6l7GUiLv4OD1D4Bpmtn2iKQE3e9Po8T/k3QY/ve8uK7iM9AFUd3qpnizL8n
	mLBVS4gZwFzlB/Gh/ZX8o0DdNDIYQ7mqH0V55Eh4OXSXyaq5G4r0gPKJ0vmv7/PjuBjdt1iyuIa
	FbAKg1PxTJAi8bQBJ9Kou7dQvMMTC6HVO8kQuRhTPU28QURSjGY8jpkxMSIDeBRzz3s5gjq4UV6
	Gmyho567rU3CxdmknxypPu6S5eGPYVY2MbCecnjd6qiBHaFu4wk632U0aRQxYjxFVO7m0Ns8gKQ
	GssqYyg66SJngudUPK8i3J6bfYZ5zJX5m28tucxoA8WHTUKp1tlAWZh8ZzTxxUIsFEYYwzO6DWO
	rgcXOtkLXI18deo/3RHUFCirM3wCD
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr154022966b.37.1797949944121;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:17 +0100
Subject: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1039;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=31rIq73et/52UiPHyB9Y488Wmutm6BZXLlJTXRH2AfI=;
 b=ldN7Br/mJFiOUtH07YjjqL8sKJJUEg6Ad2iUmOgGkuW6ZhQrx74F0OROrJZbJTR+3oYbXmK5V
 es32g1pkYQfCPuw28xoEsJhNRWuVvU2PBm9vTNkbUM2yttTXoMxLGVW
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

