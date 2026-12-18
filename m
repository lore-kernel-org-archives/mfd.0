Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607247;
	b=Duj/FE4Mr9VEl5snI5ozMHRAUjBVUMUXRpkmUzL5ZG4ZyYDyusRUNEai48BwJhJNHT2V
	 UaOn2ayDFDkESHUOYLS4yw78uJumTrKMpqaurfcoEMZgCMyFpD0icTUpfLLO6fr0zXyMu
	 M5omHgN7pjfEgof1m/+w6Yu/VPvV2UYVEQht1WdGpBOplncs9JJOesEbWz3piaWThZ7sM
	 I+9CP2Fsrmj0/fRDTc3ykAlilUcN03hdzzQ53bate/KV8AMqdWa9eh44t5HNFmRIzYdvP
	 M+f9vmA+YGTmKnVr2FlH6Ti7DV2TuAaJNXpbr5/lZKtTUOIXX5cjQP4aupP9z8V15JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=XoSkJq/RJhHIodkrEG+S2F51niuCQ0tpXVvPTt/k+aEEiBKwZms4lFbEuxvwFvgZO+yf
	 3tXyvWcdscovWogoSIzcy2KjkbvS0slgpA9fP5j0ItD/gW8mrrOEvbQj3J0SeTNAErx1q
	 d5ePw4WD39gHG70RYnvrC776wFH7qFFn6Y5pv1PK9lyx5K1i8+84NhOsdAChSltWygvIE
	 mgR20SmZkEAnO2OA9PwUhQCh/zZPx3Kq4EdeMifj26uWiXUMFY3V0HCsoNhX6IS77fzpy
	 DK5FCKMYFTr/Ca2WcIzLLUXHkMKCq0IV1FGjLLtrCg4jxtiAJbwQZBSMeOh7pDvxeXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyAvMH6+;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76336606A6A6
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76336606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyAvMH6+
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f56797e5c1so5610735ad.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607244; x=1798212044; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=ZyAvMH6+OZudBXlZpVazT2yY3cNCKbSIqG32gJXVSrMERWmxAQdP5lc7WF5cC2nP7f
         0BiIOgSM9sU3MtVBirDHgZCYnEUavuwj++peXEmt8/64XQ9pryD3iIBbmCMZobKwyIu4
         vd5ZrDR5uF4hOyWOxtSiFsHKcE6/pdMD9mOaX7Z7z5QGUV4f0lvyCV8jpZflfyIO3w1U
         N/g2f2qDVvD2Gdygk1sPs7ju2O7BWfxA6HCfv1yyYJbFZjc2TSKSs5Ma+x0QteJzXJZZ
         alawPI+xq+2Ovme0YS3/sV4OCxNbtpIES0J+NCOoN8IkmIVHT9u+qANHg+8x8JUPOzce
         1SQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607244; x=1798212044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=Oo7IqaS0iXgHUSsf/1lWLX10chZzCq7ItotgUzNJLhr7NfeN8qn5x/kaRR8KQfMttf
         Lz+QMgceiUQqOyEuksQTBJjYXCW2K2p89ddh89Av/h/3W4tUZKQ7djtC0N7OAEL3wAdm
         ocn2pYyvVLHaYGF2s1oVLPRAJz8HKlnIMPvTalL5/BJHpWWHZF7z44jqDu6s3Wv0SLa3
         8+0jXIsrbeW0OpVPY4fnEFfT0Pf3dYak85JNSlq97kmwS+lP0fQMyk1Jlw1I9RjBtYhn
         7NODOhEKxJC5/51ceBfKByXyMOw8ifF6FykhAQkn9T6OWWpcmUwBjX39/nWqLrcSI4+j
         F1TA==
X-Forwarded-Encrypted: i=1; AL+hErETSMmhMUECZOuytlQV+v5/scMHidkTS+4eK2+eqrWsdZrqvHUy/kpuQZNW69XHKTqhyWY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEgkQH8TlcVZ1Zur1B2n9nWaIl2aCC3NTXaH0f74Qv68R0s/pvu
	BDewRhDPKkeTxGwJ9MCcjBQSes0i2O0XG69xBBJ1Km5DXwqwPAWMLk+X
X-Gm-Gg: AZFdTZeZfZlxjDcw3bkODITDXie1mP6z6KyLO4+bwO7ilb60roOI1nvv5ZIclRxwEwx
	D1BvT1zOlgZnV5equ+J46wvP8z3sfU2CV2uwNyuaCqO0vpbr3uQOzDgaMNoJgDiMHJqTQAGEwZe
	tvRxbPAwp4o0jioOq7yVT1Rn+2RJhvbqmzmuBx1Wwb8AzEatNN20o2q4Q1frIkBGbrrgzVP5jQ3
	TiB4WQ5agMEt4qIIt2lUUNh5kvE6AI3Hmp0bdEE2SZPrUQZO2J6Ee5Xbq9NjDoxvelT9JK2Fk7L
	F7UKgFAuM3p2ViwPdH6i74qbdISzhFdUrwpNcDNYGFctdJF5ah7BH3ekVqn5mWV81HQaLTSUjc4
	JEo4DPkXjp2fWYAFWS5klx10Yulhy90cuDoOpF0P/PTYNyb1rUCsBxweP0/337x5cYgPmhanjAo
	DCNhCW5uXeecsJ85z1k5kFguggiab/N4zYeO9ImR2AAyozyqGmoZGu4NSp4l8QSMgvegVgVmYmJ
	H7OxtVA106To46LVSV44LtGcoNNkZ5RueB6pKSpuqfvU5sV7cj1vqwcQmtso1Wfw/DLd4yTaUbD
	5UbaeV5Tp4nn8St6SXtH85KZGtgDPJskzCTlAgv2gmuvlZdQdIBPM6clROHnq0eUlUjEaRyE/WI
	Mn3s47ltfaAF1qrbC+wGoR3axZyteyz29tbJRp7BorT4EvRSVP6+R5aHxowwS7sqGT0iOkqH1vI
	o=
X-Received: by 2002:a17:903:2304:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f548b4e0cdmr55291255ad.15.1797607243503;
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Fri, 18 Dec 2026 23:20:15 +0800
Message-ID: <20261218152022.13561-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
