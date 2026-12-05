Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485064;
	b=Z1nWygh6npGAQYjesTf/o0D1by/QmpIZw5ybTtdD14IJi2hXVe9CcVK7ux8PSsRLNrle
	 Q7Re/p9sLxUeeYX4P8eS1tohs9thzNtPUSb5DkMP3Zu9iVSd9P0CmE0jg7DfIA0jldWd8
	 NePDDPvCRXEtDaf9jIc4um06N3Rs6/TRgoB+jNwlxGO0QLI8fmr5ECgkD+qPsWshY4eEj
	 zyzw2Y5TH9x/FYObWGGLNHjUMHCpBA9b7YbDz/Dy21nx6nWBDcVn8e6j9rDXC/PLIoerH
	 IwyXEoNJhNXMPpLFbzljLCfOufRxGiRm10fwE5Yt9lIhDQDP4+GsHQjxKoJwR8AL4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
	b=1uGuAoB+40+tJD7gG3dSMf6uLgQa+sBsbtbgs/3fKb9hMNl5k2Vx9lZCWVsv8O05bLW9
	 ljhOvmjspp7edWIG4nmFWrRWx7crHwfPn4WrN6iurDV8qQjmEjsnFIJQiWp3raysMoDmR
	 R/eKfOc51Mdmj49mYTNFXBwlNBmBvbMXlGItEykHBZRdFY68IeHi0pTVFq4I8aaRy0ONM
	 MXhSGQwzmw18fhNXRMugy998fVXyxutZVZDddz75BMe1QZoRwZuTobd1Q/kVAEq75inue
	 nnEnDNJDAI8p3qIOjYjsOOH3suwPEwqmrSVAJuV08cWFk+6mc4NXU8SQskzm+d9cd4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=SsJgq5CQ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04195606A339
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04195606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=SsJgq5CQ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1619359f8f.3
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 07:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485062; x=1797089862; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
        b=SsJgq5CQU+hCvrlKlzwBXW/E6GBoE+cGOkx4e11/De2zB6oU8E1aa90bE0BfaZDtjB
         J7nN74grsH+WvlNKv0o6nHyoycFC3UM86TxDunOwn1z6/SsZOKoURTDch0sUDSIEZKlc
         LLECCyaKx30/yxMlXhC4hYMvS6tNQnxA6pWvslfpyKdfopxz7l359pEQIMZEYzrGV08M
         8JxMNMkkh8b3fEaWeQ+69G9XxpS7PWcf8qoRg5PyY8gZfCc8R5SBoEOT0VsximIjtwWO
         Ca3q+AibOpkUumbE0mMxljN3Prdap/U7qiIifoTw4M2e52wl6g2wiJws1HL7aEys94os
         0ipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485062; x=1797089862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kszZBy8D7vf9LBz8eRp52q66MYnGdvZeXh+lfN/XTkQ=;
        b=DOIItqdM9RH9FOxjNcxIyuwThz7CZ7kLTOETRsOT83y72WCO2I5jxLG3t+LGGIqnMi
         PcwMJKfFvdLA9l+fcQER9Mt9zG2e71+Z58pF/vAOftH/+Rn/DtaIcWceKP7BWlQOdmyt
         2OgOqbZXOmEdC5wVhzOFtYWGoVE5lrBKOsDYA/eAiEvhsQxfiZQqZaHP2kWIpNqioJvY
         210bC4YOxAGfjcm6V9CMqZHgwmtOQciaYOWJb6AeWPvjNQo9Ei3fKaiV0XZcfQ3LcBHr
         4pmMUzNvasTcSldEfrNOjtXK3+IBYbiJJ4ybbZsA0d9yY3KJV++dDzqaLi3sJvyGjq0z
         gzjw==
X-Forwarded-Encrypted: i=1; AL+hErE1O4Vt9JcNc0i+v7JxKXgH3jAChZlN2YPw7pFl18B5E3Kxy3WvdejWKn1YiU5Fa5N/DT0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEnyGE6fgNk7KdvXrf2WoKKYASBpmXASTC2fzkINl8CvUwYwHkp
	vrZYeQct2G2VBCAK6k3EDqg6G0d9FdMQfS8b4fE+E4B5+GkIYcqAbf1D+pcU4eJJQxA=
X-Gm-Gg: AZFdTZcIAmEAGZIUdcKsRQBI48Mcx1zr7rW0JVv3Thj8fAf7YSLYWLWEux83d0DWo9a
	+kZsMXIrTv64S6Y2qKmJImgqvwG7u+bwDR2MzlFbIpwxpVKHethmBFa5UfGcKSmd/HtTPO9Qukw
	2Uhu8g/CA7pVQE0cRNRJUQ3zoKl14QzPL1tZRIotAliIbF0GaPn45HWW8IdgFUPkJnhB8V2CbrM
	JG01MG0tLAo/Tks6d8vsHHSJT2cBK95epmzGU66X4NRUlA0pwvZLzVxMLqZcV8D/orOPurwUdQh
	Hezdy1H5YTshmdLogF6wXB+mmqffrGVhpyAewuiIcALiOer5b9pDKBsxsMiX+V2bM9Tpg7oEHiT
	b9wtn9ZO16Gyy5Gmq8YbNzGh+t72zGqSBCX41n7jagprn8M51ApHh3IcOomGoaUmFQyttjHg69K
	dyEt6G4M9Ojma6mo2pUmTmym0Tq4aYjz6joB52NKXmDg3O+08hc/i86bF4ynNaVY38OWg1iS8JH
	GSaHx9aRpoCLoe2F8rSC3PFARpnTKwx/9VfsFanirc7cIQVjZqMVhfYbOKroraO6rv4lofgbl1e
	1YVkjP6oKt6W1l42FIEpFYIBDswRAsDn4xEeZTlP/gXWc6M3RSBLQFr8ofinrs0=
X-Received: by 2002:a05:6000:3c5:b0:4a4:368:409d with SMTP id ffacd0b85a97d-4d1e291c322mr10599300f8f.3.1796485062466;
        Sat, 05 Dec 2026 07:37:42 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:42 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/7] dt-bindings: mfd: x-powers,axp152: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:18 +0100
Message-ID: <20261205153625.21329-2-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's interrupt line is optional, as for the AXP313A and the
AXP15060: the driver then registers only the regulators. It has no DCDC
frequency setting.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
index 45f015d63..024de5553 100644
--- a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
+++ b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
@@ -69,6 +69,7 @@ allOf:
             contains:
               enum:
                 - x-powers,axp15060
+                - x-powers,axp2101
                 - x-powers,axp305
                 - x-powers,axp313a
                 - x-powers,axp323
@@ -85,6 +86,7 @@ allOf:
               - x-powers,axp313a
               - x-powers,axp323
               - x-powers,axp15060
+              - x-powers,axp2101
               - x-powers,axp717
 
     then:
@@ -108,6 +110,7 @@ properties:
           - x-powers,axp806
           - x-powers,axp809
           - x-powers,axp813
+          - x-powers,axp2101
           - x-powers,axp15060
       - items:
           - const: x-powers,axp228
-- 
2.39.5

