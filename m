Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156269;
	b=yeAgBNmfhThJUr+O63FqySrlApTcND1/pRjfHuuVXQ/4f4Ons8Q51Y0GxzkWveVSABjw
	 tkC5FV8SFh8rxJCERDt4kHmtHiBH4/yy7eRtl2b/f6Q5wd0W4wp+9AwnGkR40U8VpDKa7
	 os5qjVKNSE6pAE69AfYLGnYWmS2aPR4Q26v/sE9QECscvfLYbys2mqGRLcwaYXAPhnOku
	 XPNitzb6sFEcWVVda3UZgKdJBRbEptZ4k6tYSBemHDacgCILPkOfAMOesf3spjodJtdxb
	 Ih70sPxFWysot4Cl8wVvDLpDYlXP5/zzbS/e29PQQGBYqMVtHcNsFmb7VlRU4rvR+Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156269;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
	b=zOYmywizrhYbWRniRUpg9cOCPO175NTj8AtlzvY9YCXftCJM3209pJB0FCpnnu8aKGD+
	 kA381NZLifRi7/7npVGMlkamBpgVIXTLLbkXwYOJZlJ5sc4kAhOXBasOTUO2eW1Ps5BLq
	 5E5vWgesLGo/bPF3uOUyPaMZoBaq2xLaOpBTIcI9v+XGOalvexRbTmWNZDz3nskTic0/L
	 eS2KRNkCed+fBFv20u/XBkDPN2WJePybK6VxrTlRBtZtlHHwmOlv1hUDb84KSrUtx1FHz
	 IBo3yx2Gto1FHULM6FzXXQKxRG7cvKykY1qm9lDPHQBy9oLuMEvThksaitw049azyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E704606A69B
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E704606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10028265e9.1
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156268; x=1797761068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
        b=VEjbX+ryZc+8Xguy/wZV3quZyZfKVCQXe82w6MIst+qLrT1kU/26lgp0hHIEzdQGBb
         gRpIzjbzl0S42OXPAEuBjIYw2ndu89LfUzmF/h3080Y4+u0Fj0PVxH27qWTGDJ9dFxii
         R32MGqpN+wiV4rBwp9UNuet9lrGx3rckq6A34YtDU4mzAr8qV73BCEx8T7GPla0B65mf
         Gz2ievEYrtY2zkR/TNnIaY8fnfI5w2zxW3mlC0nfIMXEmx4qqR6I3Se4NRBY6skj5YcB
         M0idP3E+iV7aTdcgU8VTFFkld2V3pZl1HC0BCdAD+MBYeSfDkUJ2KrHGToHVYBQCMRKA
         jeSA==
X-Forwarded-Encrypted: i=1; AL+hErF/9GeiO7hFuKhK0IceHjr8uT35h+o392SL3kWAVpe32t8uJyHpISZ3LWL70m5duogAJ60=@lists.linux.dev
X-Gm-Message-State: APuU4Z+u7C+Ee7ud5JJtBo8lCcj1j9nJ1I6UIgn7sMeLYrNo2qhrDLro
	Ab0hUStBFKBfTfQhWQU+QhJtyzdoNkcpObdaeKcA9L+6edpCAXQ3P2P3
X-Gm-Gg: AZFdTZdyPFm2U67IZfIF3ASfJS1RX/OlHRxhBIxJws+gC0QSF0S/KEylJd2z8jVXwTq
	IxcZTOEF8D1MH6Zb2VKPzVB1GJb6PDpCGz+yrEytlzYdoaCvIza6of/YLE5uw7ahpU/0C8Bb/Qn
	3HwlNBn6x+23L2q9DYxRdVY5qWJxn4WHlNIoLGnsh1wuwukUgF2nf92eFeWHIZgh16CpfohLLpx
	y4uS9eAkxbcS4vXmASH2TEcpzAWAzy+WP5Em0rj0vTwr4rubBI8dLTzPiSfBm7iEf50BsXwlsuC
	r2m0wPFA+FJi+vE4mr/2IbRpBUj69kkEJkaqqWi3FW+lC1VPRDzmEy19c6fG46gYe3Xmzvg6SC1
	EjyjNXRqj4XFJsK/RjAXfU1bL6OAle07OelbxJoe9e/UwpAyl+/u9rMtuBy/Jg8L7ZzNeDvCrTR
	8gTA6gkGHwx97GrMRjnoFoUJ/8BYsdf2LMRrURxGQ+usVpUCLnln3Jq7TCwodDsNjrqBJLLzJJK
	AxMN37u9I+Ax51mhxpcWS6uFaj7IPHwAvOhhSLQur+t8UKm6cY/tDVjNz8SGNJ+LdNFaXcwR2tI
	Rb2X8HKCELvcj3aBFq+Dnf+RT4FfocfnGI9edA3IWYShH6eldV4+fgpnyq0e4rvzLz/vXQMmW1q
	QBPCkl41+2ggX2Q6k5JFQWbO0dYVK2Q8upC1+H4cEmMHogw==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737;
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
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
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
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

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1

