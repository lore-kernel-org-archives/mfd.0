Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=a+17XPjybgQEjiIT9yjKH8Emx682fAzhTb/NQ0pwqAqz9nZXjtwwGIFvB9XAVeT7t0LW
	 /DHZEpKQeyTOHNwmfvjmZ0o06gKGMisGo/2rrjDivhSzctw7nhGbBAwrzkj5aHJHFqXlf
	 QMe2KYY4c5BU1Lgd67pCZ4kc6nsCPePXDL2xv1878tC9FgSeASt0Jr5PsqvaIXPty2Pz0
	 90vpftfSr6hoTe+CJRv++5R5M8nnSEzhux8OktdBYd1OKXcgDx1iunoU073ShgwPDLD83
	 IRnmf7f5NLhLwQrw6/J8BuDF6OlhZsJLv8hof4xY9SeSoTaL0ndOA8z8DidjrBISwkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
	b=z/Pah7RMNz5FB63ePMmGqLp+klCnumxWsG1UhfZ/14dBYDGpe7Ervv75A0z06V1xnL0L
	 BWZCj9My34MIm+eaIdZFkfPpPf7W5WrAnS41e2WmJh4jjfj2BvAulHMGnNMYbxRteJjiS
	 rdwYiSWTOSs1wy0xWsmOChZpGoWAGyimTP43xXJ1UIfCQfmzmsCQDioE28i7n5GUya0XJ
	 B+8g/pD4qSkzhRDze75HQICaE266FCMUDbrdxIMEuGfD/ZV1UOsf5M+ewSA6idwzQZgo6
	 LYqBpJr989dHkhm0QVxPxaDY+YxJYnGNHZ6N1zyVg+VSudz6aJJ2zZcr+nAQr0/pbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=in5436Rx;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9AA606A339
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9AA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=in5436Rx
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so362406566b.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611993; x=1798216793; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=in5436Rxd0XO/XnA6pVb27/QvKu4OM0RTSbx7+/4etcNBfLM7dfC7OUJnUPutERUTD
         aWdOPpMoB3TZ9baxQiH+bSad7VxIWDfAJOOECbFGzWyXgciq0pv3wfcNlGwjSl0FR+rc
         3g/kmNrFmo/Rvx+C03EezlGg8hekEH14gifp6p8nNmlq99XYUfrs+htyRTU80GrqqMtL
         MuwrfZ0zi1PKXnA0ofW8QHZnmj6mtYquZR/KhXWVHXVj7e/tcje9prCl/DU1cPMfFdc9
         NNgmKUzqbEYIc2Y98KwT8yy1Sp8T8xmG5yHkSU3ShgErO6bOqHqk57qNsrvLpAirkczd
         Femw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611993; x=1798216793;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
        b=DIosz06xTOP6tZb0jkDLE9gcEWZ9AfeEg4f5Cf+uq/Hr594XnHQdap0gLk6jGLS5Lr
         pYJ4g+34kg9TLj3zjuPK4ocA5J5/B7XOEzB1PT4plKyd5XlxX2V268c5JVcZ8OC7DuJ3
         hFRI8iDFsI9nZo3rpx/6JaSFzVVUbmI0kn3amgmLDins8Pehr5D2VYq+9fuymyin8Q2k
         u7fz50Cnr2vaE/w/aKfTCWANtFqtBNqBco25n7Xbd9/5VHUqGuIx42AohdJ+oLIJkKA7
         aa3s3yE2r/kvdFtO4ak3HKUrIPg7FG6u1+Lb+EcnHa73olrzKNa574abCMJTMZGPL9bY
         NoaA==
X-Forwarded-Encrypted: i=1; AL+hErHGEOdbp9vxDzLpWrnZvz/kjaSBXmJ0TKM+2ONUDd0pnD7K84IUPspXviGuGTIdBN9T7Qk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDJYY+JUCzo9cWQ0G9+Cyb/e4VUQySI8aRlY8YXAzhN6CUWBj/
	6qz78VwBV7agMRKTFWWzvqumUVAcux3/DnRz573ovNgsdAxuTaiVGlI//+FYRh3b6TU=
X-Gm-Gg: AZFdTZf0o3uO/iSUmFbqDXnPM2O9TRxlq2qFTe70RFm5KiGK5ajaq5l+wstID21WMzI
	g77l75MaVIbonD0hnPRFdAXZ5vH4ue9aandqgnGFdzplyGDolrlOM5W7gAImdb8LrWTVyagb+zX
	N9RWo24rsg54fRTm77CXzRgC65WbOztzbLOAvBxXZyYvcNUb2zTWR3p+Qvmvq7GWXZCTLLMIgZq
	5oV7HjmrrKHWOdzDvjH401BFYa2+gnoH7PmVHL8YITgioO1gzOjHDYTcAV+DacEyY7S1I4oepEP
	WpfK/jzQ6GfdzQZQphXHtCcgluk82rLnU3xZrwBQuZ+aSkbNaYOs+5bbk5VRyF1YHKWEm6mS9ft
	fIFvcQ2REzqAehzGa+cAGaUyWXWMxqjk1UFlLZo3QzmwFITWu3o8m9Ts4YvdIqOz3ghxeynd9I/
	Fo91nxEoVopfcSKAnXZgKOARn30ALesK3sCUWiXTGNT1Z90xXV5PwuFrzhgy960MkAbSLxKSECY
	K/adHn27DpnPypJATr+yxoU+LP1W59TuB/57jcabIZX2uNNkCYd5LHwHLtNuWAWKig3rnQODlTJ
	4/d2B/70ypvJuR9I/ELATxzHVOzCUO8xvUrE/4LmKdcDo5Ca7JsWFLdMCeqvbeavk+Lj91qh3CB
	IDHvBWfNb1BJoeDSVrKgPfJSTgYWq
X-Received: by 2002:a17:907:d0e:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c56a35c6c9cmr466051466b.19.1797611992833;
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:41 +0100
Subject: [PATCH 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=818;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vpWl4mhs42fKPtatK9tXm5kVYfkMuxd5tbhLivJDom4=;
 b=+aIvMToqHuvBVI9sgMoC9mTqCxvP6pAEg/jQPscbJcOq2k9+c/6I4HCnUSY+9tNSVmoAwR+fP
 WTD6q7BfYmRBL7bq/dTaud4XufXmry+IBGl4M66+bNOu7hX/UfVZvFk
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

