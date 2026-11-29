Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977922;
	b=SGTLPQH/kdMxGcWGo/B7UFN6+52JhjaeuuHJmn3tMr8GC5WEaW1bFrjsk8Qam88cbGsp
	 8C33lAxH/b6LHRy4TNQ7AdAFXY4Id/OaI9/U9dfUY6JwcxvytF5P6zoSHh6zSMlL4bDYb
	 h/GlIjtP/0leIgRviIpWtO3LmREzqiF4XOQBJn9b1gxAfFY9CkT/3MsFKtrcVARfE8TWI
	 DPUxoGKtjiqFQCtoFHlpaX/o5W3fVOKAjZmOsvLBynqXuzKdgN4mxQtqYRYQJ82ZzEx30
	 ck69esI21Gq/Sj1gFl6K2BjkZFkKeGEv7dKBeOekv/5JyMGD+DOf1SuXC2s3LDA97zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iTzNZ4PzXzYEKOZARwwZVDD6ejQ5aF+SOj6FdG/3IJ4=;
	b=gG0Z61Ak9wpUs3bmtYZbaC0pnmKGOkijbAjQ2cy2z8JTjByXgHCGxzkwNXCbA4hqOKPM
	 LjbjIbmCaKrbJbrrg++sWxL++Ky6Cg9IHkARgnm848MmxDsQwxXoyOjUfaG/yizJhLL5J
	 I8KYjV2YSv0T00O7L8SPcUtX1XJNqQAQqd55SOUU7b5IrKWb2YLOrYfUuiFKlgg3XVY0c
	 Ezu/W5kfU4eIEwB7LB26C20HVEvE9wtrC7EltxWwYGCIsptuhFFEYp5PF1VFZumsUa2hV
	 NxUGKCNWjYleAnWQ9D+iF4vLcumbuAEx6IxKSxCsy6q2rsdymEeBeHshOsMK//0UTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=031CS8rL;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0F6606A31C
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 18:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0F6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=031CS8rL
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d21051042so610246666b.0
        for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 10:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977921; x=1796582721; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTzNZ4PzXzYEKOZARwwZVDD6ejQ5aF+SOj6FdG/3IJ4=;
        b=031CS8rLROGHMvk1/9+Kp3hrC3lmjYHYHEIo7p4p+fZndQuKDW+N7Pq7Ai59osyg77
         d1GShV/zlgFpUz5Q4g7VPBObUPiXipqry4KVD+Aez3+KYtqZ3IemmhwQ105e4eMjENxl
         Iv5+bYBgqW1jcL8rqQ5JrwAC/WrhFnZI1n4EqfY0YxDhg2U8XPdMHfWnESHdx72JPihH
         Gwo2wGCqCOZERd4bffkdFdCWzHPnR/ENZswESn0UtpNSp1BUfnjGbYt3y8nlLKJCa8rl
         gK2CAudr2a8CnHMIxeaU2/+xPngGLhQ/SiOQA2pWoctMMy9qYh5PrqnI33uTI6QZWu20
         2JFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977921; x=1796582721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTzNZ4PzXzYEKOZARwwZVDD6ejQ5aF+SOj6FdG/3IJ4=;
        b=NwzIvOJWivDo3y9gd8+lPZFMRfQZJrMyDOcMaveuy/dQnI9yKWUcX+t+OfJznyDRAG
         6s2+v2Qut9Az1TK2mf66tHS30boz4VMdrs34p9HoM01x8GxaNxwW1z6y0HwHYLr3/H7h
         JQuPOshYHW6AS8QrLTynfqcpV4w9FTfGIh3QfIAauLaRHoK+oay4EoAJiw1IYUlh/Q4a
         pQgzwdpJzhMNpPJ6DuQUefnbhSpxDcYfL2X0IaqqzpjA39PmMle4PN6XtpgtF+RKfMy4
         uPJ7kAuEND1N4EshnGw0Q16H5VDQ+RVgH0v2KP8JHTD8EXNpvrvFgTpUwqKYAMpnb4Z1
         32kQ==
X-Forwarded-Encrypted: i=1; AL+hErEVCWNqCpx2q3bw/FgQ6ZkE5G9FfMtEeo76Bj5qj4hP1cFwfJ9zfpMSQT05aW94KOIZ6ic=@lists.linux.dev
X-Gm-Message-State: APuU4Z+n0X59iWxa4kZlDimGWqp1cEpBz0yjzLiSPN2prH1rhj9h9q4t
	U+AJ2KYzLNrPqHqdHQn3tTBNrUsNx3w6mUwaIR/q56Ay3okEWkpuD6k0
X-Gm-Gg: AZFdTZdb0/o+6MkY/xPx4gTJYLSVsunsTBQ4PEBd4JnuPJ+GDJNtYYuE4JNrP7RPmHd
	rKnZAFRLyzGmPO2btx/d9n1RwqCcIGw1wYV4lcLjY0PV38PfiaktAjL+xk0rLkmWu8pd3aPqf1o
	I6Rdp90IpiMReUJfdEpSgBspJoY983FkXIu6mq38l94PBUx7IkkLvqSzlwFeK+R2RNSpxbpBIA2
	FMdc4MM2s9QSn7hw9MJi14A/pisduouJAN2mfo4DlzBFpuv2dbk+IbZK88Nwn4tt11ohfj58kq+
	qNHeuGm9+/SOCjXAP03Urb8YKt3hIiYLN4CKPrC6cm6ztS0VKnhdqj8WjoIajrZrPBJDAo71eM9
	EDygukvSfndmhcb2jkSvJaocgx21mj8+c8BLbac2DvD0eMCJ9lzVN1o6Aq7wsDiwkjEtcDzF1cD
	IC09j/C86CPej0Vu67JiTK7s7n04CV6kfhctr5yclGAh9GxQ+chQ3GUEGCzX7xi5rndFRCBbCkg
	9N8rnDBEsHpWpwgGj7bVan7wpafp87YSbJX94SXUaGgXhmOmTRaVhyVdXy+qTQZl+7Xv7gvGFGQ
	A8yotPoBRLbR/emzsJOFuqnyt+NsFUmJgVXre15WVG8G1tX8qNr9rAPsKfH5oOO8k1HcQnAYjLP
	98RWUX1CzsOrz8JxCQGGqJ/qTwSzWr7Q=
X-Received: by 2002:a17:906:4550:b0:c4c:e713:d296 with SMTP id a640c23a62f3a-c513a893bebmr1842222566b.31.1795977920616;
        Sun, 29 Nov 2026 10:45:20 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:20 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 1/3] dt-bindings: embedded-controller: asus,tf201-ec-pad: Move TF701T EC into separate compatible
Date: Sun, 29 Nov 2026 20:44:52 +0200
Message-ID: <20261129184454.183355-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184454.183355-1-clamor95@gmail.com>
References: <20261129184454.183355-1-clamor95@gmail.com>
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

The pad embedded controller of the TF701T has multimedia key handling
linked to it, while the P1801-T and TF600T controllers do not have this
feature. Give the TF701T EC its own compatible since it requires a
separate programming model.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/embedded-controller/asus,tf201-ec-pad.yaml         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml b/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml
index 60b6375864aaf..e1ceda2c8c0c0 100644
--- a/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml
+++ b/Documentation/devicetree/bindings/embedded-controller/asus,tf201-ec-pad.yaml
@@ -26,6 +26,7 @@ properties:
           - asus,tf201-ec-pad
           - asus,tf600t-ec-dock
           - asus,tf600t-ec-pad
+          - asus,tf701t-ec-pad
 
       - items:
           - enum:
@@ -53,7 +54,6 @@ properties:
       - items:
           - enum:
               - asus,p1801-t-ec-pad
-              - asus,tf701t-ec-pad
           - const: asus,tf600t-ec-pad
 
   reg:
-- 
2.53.0

