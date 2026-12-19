Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697304;
	b=etbzvUpsGqirv8wiNLT/gdulHN/DI2Sx5m4i0mPABlqUOF6YGZ8Lp7opg12mwdTrNWjO
	 rR7g9tNQZhHO2Zd6Uq3SWdvWVw9Qywk8TXf5rKNxYuuizNGJbXl4UeLF7AZlLLf4LAEz5
	 rofsNEm5FBNnLMXMsq/z9RLlFSpV68WLR6edAtGNYrOpx5dYwF5DXSRdwR0zwOtLYw9jp
	 Mi6RVVHsnB08tVNy5iuVWs2Hee9ANdasZlKZMt/SdfeCKGyneU55YCUsGyhQjbZTO06Rt
	 q0pqvB7DDorv7rvkhR0P4JzL+Qlib3kBkpxg5fxjpXU6YcqvQm/OASezfuWKQ1BTycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
	b=2WoNbHG74F9bcInooliYen5iJjxiWO9OOUvVm2zPPUP8ZkKLrEoG5Iaptp6Kns2MyhpX
	 GovKgxBidGp6sqD7kF74lUeJDGdwkjOPLT/nTolvTgFHX3IaqN8gbtDQTFQNryKBJoJ0y
	 UybYDzr7OkCXS593syUxx0yqUX0kFa9kxXW/qe+VnylopOpA8ibEpZhNMwqSuBLRpVTi6
	 ECz0/RLgRCvUgB4woBDI7Kb/hgpaG3qNT/uNLCdyyHoXG4tXyTYaJLfFMBjgHSjBpQF/i
	 zETkAx1jzPs2cseGYfa89qoUN0udZPKKNH68jY4JFDefehbpwmza5ay49z+kEW84UGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEZhGrbB;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74CE606A691
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74CE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEZhGrbB
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952e8420bdbso1382385a.2
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697303; x=1798302103; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=IEZhGrbBWZtSsFiWak88687ww2LmMGe145xgXJgat+QGfOKTYmuoR6/JGX+eMxYr56
         L/c7o+ewo1NraHNar2w5QxL91//LzqBjzhY2R+URQNcaOM843TeV3HOeTzuAouJTyTpx
         Xl9H4XviQdgZ9BPR894dfXcFv6iiM4t+poetHW0a0JFeOj29ciMx+OwKK67BlOEq52WS
         2YkNVzenS+0ntVPFgR540zlmbKEqpEjvCEzHIwE80HPy+7Awt2JSq6Nfp0pP6vo7fzd3
         L4VtK1MKmp4/fGSBPqx0kxDo97eiWGkbWNBo0JNYIGfh4yMbNxuWChNg1qXpVtiDyS1s
         VE+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697303; x=1798302103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=XuTnSseLACWZwr6QyHqssUwr+UyEHhI3Px3zoTEbQjhXOAtUG5zBv7zedvhaZO7XXb
         Bh+hneSXnJKyVV4qeDtbNxwUWIQu+SyjtOMXZQXl3oqMhlXm7fKBB8omp9lujCW5heSe
         xKMoYMDaqVsNiXgCMnFhcPSVDI5OyZT2uNCoOnAbicJCie4LQ4Px/Qs67gEO3iUahGJa
         A7w2wLu0kKYGAVDgjENbxcuC69rwBK09m+/+oIx9BJdSwbwm4/jQ0tG9iufF4OsKephl
         9J8sGB6sdSR+b3WPX1eVqYVl5OZ1o3LdsHj+BjHP8CRzRIG5Oig1CGTgDT1FbdFUsPZo
         +gMA==
X-Forwarded-Encrypted: i=1; AL+hErFpKF7hE4BU40bJuv1XRhPwCTbTnwLnQTTx5DyuJwo96HJDp4ZnkYDlPQG47usg+0v6jC8=@lists.linux.dev
X-Gm-Message-State: AB4q+uETnGliB3t9B+xi1CMZqM6wslzghwcTysJY/qeadz+Wu1MG+/xE
	kZs8n+M+5UjUuVWq7mj+gqVelE5QONbSjzzD3LfKL/Wv8LiZX3giPpTP
X-Gm-Gg: AZFdTZdJDQJnbvrkk2dBlRYNS/e2/pNfTjGBvZ15an2KwGt1WBalggzQ/qU4QBblfTa
	3Gm/RGQI3pg/rHPUc9+Z7tBq9OQyQY7lUyPEtIShvMpUYZlZG7GVJW+zuya10f2Awm0XLfn8z4U
	LiQGr39h55J2w8AvOWouBiCkKAH9OCcvUwpQ9A5GdnnxzLZ4uyI4SF1H2qgJ7f1SMukbjS31me4
	L4ihRUholRowpK/yViQ3sycBjtzR5vrepYA3A0T3EkiC3M2WY7q/Q6BjooMfMLrnsSYNQbAFE2y
	qprNY01kRaZS83lHQmWtCRMsYnBXM5E1RpDMXuAwdMnyfDXdjU7aZ/KyXQGuEBYaPb5/u9UlGaH
	Ndd2qHXKmRvtJFdj8q2zT+84ECMmvUJkobroxcPdxIo3YzpDrghK/LvGyIMCBO9aQLQqddMkdJt
	gmUz/GAhVSFTKPZ1YLh0UkMHqB+sEgx57lZOaRaOdA6J1VQvwFGwmx4p5KTBvO87edWZf8TODxx
	xcR/FjTC782OAJ6ulUn1/vhEd1M9AKBP1Y0idPng5WKWeMZCyD7qton1jT9yS2sIBpfeyZdItdD
	6l/EngHjVjgKPOk2uZQ9lyBGy8358Fg3x62A3HpHCbGJrclNHtbHJSHhpAosbdOy0WKQBY4njxn
	M
X-Received: by 2002:a05:620a:2309:10b0:93f:6c76:215 with SMTP id af79cd13be357-951de3721e4mr260774585a.50.1797697302618;
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: regulator: move silergy,sy7636a from mfd
Date: Sat, 19 Dec 2026 16:21:00 +0000
Message-ID: <20261219162102.25791-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A is bound by its regulator driver now, like the TPS65185 and
FP9931, whose bindings are under regulator.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree.

 .../devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (96%)

diff --git a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
similarity index 96%
rename from Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
rename to Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 4f829fe75d41..06164d6191cd 100644
--- a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/mfd/silergy,sy7636a.yaml#
+$id: http://devicetree.org/schemas/regulator/silergy,sy7636a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: silergy sy7636a PMIC
-- 
2.53.1

