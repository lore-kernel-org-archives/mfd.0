Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=kjfiQJWDjphjareS5/l64tzmnkm0IbVGNTvgOt8PbNbvBdYIDT8aUh0Ytia/trqbqGtF
	 4RaoVjFSPvHU9GZZx1r0vGo0hbcxlcd9jCoRzarpg/ELHPlq6aWQdkXdxckrBndP6buW7
	 QMND9Z+LCpOXNdThaaLxP7WPTt0EmT/43wNfw4vBqT58QOyvzsxrog7h80jWmWObNZ/G8
	 9gN6CNPIMVoetW665okDxKeolE4owMpb9PHoFqwFxqJ5JQASvHDAA52ZnaP5+7zW1H379
	 iuDKUsApWZ57M8Meemt/9iJUONs99+6nsCdj+kVIDCh70BdHrShgxDXqNv9r42mda2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
	b=NCAvjHM4J602oFPir5D8pj5/njDAEIC8FoySl+K3LmP5YFCI5l6mYfYIkPrK+Tpmpdoa
	 t75hJ8hduPPGZdYSUne2SqJuhWhPasWCSG/V/yOuxlYN9ICXd8E1zmKUCK0Z9UqoKg7GW
	 cRwFxJ8mjPbGfmBkR4zuvAx8sPAl82xHBDqpP3xjSZrZmrRN2LZVZz68gzVRDBlg2HXDW
	 DpfENFvOCvlllY0wJWti1fGglLG98n8wwSXOBq+CZFC2yWtfOzgEeqAMW5bH+VdQgnJ1t
	 pDLRZGLFeMuoIN0l0fpQiIIiQ9Sx8w+NDIMlkirhnXjNZhPbgYjNhOt9f+6GNSXsrvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=h2I+wSD9;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8546C606A699
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8546C606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=h2I+wSD9
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso884200a12.3
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949945; x=1798554745; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=h2I+wSD9hzebCbpECX2bk6UvF0vfnHhgVa57ZDHOdgMZIS0y5ia6XVHXxw3sObmGNT
         D23eBcCdhsK9tOUuLvJndPeiGKPJy5bExlBMA0MuhnOuYal+XWGLcFKKk9XaW+wStqIe
         Fl264gKwJHOWoJPeFawxnRngZRr0LpDYIPonF2cFUH20kiEDIz1RvSoyiWiqif1oBoNB
         b87XD2lOALkV1cHkYLQG0D9A80StYUPuyQ8XzovDItnqnf4x815Ho0CENoxluO1t/mAf
         4X14BiPtk0cn4FlM2lNPj9BI6ZK69PSwJzPNGM3b8PzZdzhwmaXsc3tSZfGO4A8ko/8z
         aa6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949945; x=1798554745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=eqbwGksXg4n7DBXjS54+BzweZMN+2/BiEsryqIHEJ07PJssMEFZwO4joyuW3se2KAN
         mSHOpMzs9kvWMqptJVgVHhW4gBweitJYfL54V4yINl1/kRjcu86zgvcBVTtvj6tfjGJO
         Ko9YwdmwzhYyjPxkZg5YNKePT98Icg0CC2PWDVq1NznY5G/lORqpzbL6XFTrH0k54FL7
         oB75PItTiXquXn9a0krhqjxrkHzzhjM3WSfBQ52Mx58+TcsXsPXfftW6Xvvkm0bPrudo
         +2EHov+OnzBaQGrkFUbf2HbP2SlROy5vBxZXs0quXUp02uYdBByxZDPvgQectFvGL3vq
         d7Lg==
X-Forwarded-Encrypted: i=1; AL+hErE5RLiA3KNTdEbw+Yd6JErTXmwj2N36o9GJlZ92fVZyo5jU7LQnfAExA65OgKcMQrOwkfk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHfktvOSDzFlj+l3Qbz032t+d+W62RVGx/I13OVePYLEqLIZ6zC
	SMx6f4vFmyfp/+iDxMmpr+whxeFmUyylgHtnHUfrkf+4WYlQ4kIJ0YMUZeQiU1HNwdE=
X-Gm-Gg: AZFdTZfY7ccpku8eSEcK1mfaRW9Q49V9+Ku0wQuE4j1SZCiQSm45MSQg6IYvjkySyWS
	ANSJs0lb45v3oKelV6+Gjp3ewpLNr7tmVmi6sHUGZrOs0v+tXe52HsmHd8OxbBGAqAMVXLCUHju
	LGkH5EGuaB8pxcjm6aE9/sQUpy6mtAyoor0/sSSdJghlAc4D6r38q2C3766cq8gJA+fiCdvrrQZ
	qHts1jBgtuhY40VrJuJPdV+lIovJfr0MMV5hY0507elesioi1T2nZFpNP0xq1V79BoZsdbhzKQt
	zCfFd1Iiynsg0eLqbgHAVLlI38xsnjEpIUH8e8btpN9quDSktiym/35k5fUjLN4U95GhP0E/y59
	LllJ91M1p0ifcLlX/2dgz5zatSvKWMSjxMCP7lmjgXyjgAo+fD/mwtlRc+MAM8Sebx8ypZ4fLeN
	AnSUwaE/mFOHML8OYnmVRE0cMeEbnzKj6abHcF5BxG7csBZ6w4cVjtU1zGZMi4GGvWI7CZt6Ivw
	+mGyLzjFnN3UkCsGfaZ6Pram5TcsM4/n+J9n1KTzNjwQ5zIiPsXkDkV0TNb70yeJKflCSGMJXHy
	IDf/YKeJv9PjQjp5/qOKVVmnhoqeuXpXjJcaq19IwsDN7ScBQf58WPeolAGxNul88A2QV82GE1A
	WYtvLdb/YBHE/QN9vuXf5RHBlv85I
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id a640c23a62f3a-c59ea828400mr147042266b.37.1797949944981;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:18 +0100
Subject: [PATCH v2 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261222-px8618-v2-3-5b8052d07339@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=b9fEIpiwXuSFE2n0kGYPtpm9jQaMza/PX3pICfbtwOw=;
 b=01aT5kZEfdUVelPTV31ShmNr9DQ/ojQndPypawkHawTr+lehJRgYlIaYLqcMI7o2k6TfdbBqN
 hfxDISKQXIBBBsuFW1A+8G64IHaELcx7Fc3KF51EOONpU2zGeVBL2yN
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

