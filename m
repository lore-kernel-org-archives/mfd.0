Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914829;
	b=yvxyMG06bXcT/wSqH1G3Kju5L5qZr8GaP+zjEaQ5+GvSOvyvbJYkDg54+ggSA1RC6kQb
	 eLRWozZADg6SiI7BAEMJ81i6WT9zno/Z8vFF51FXpeVimz+0jymJC7xpe255JRh6yRkJv
	 dDkAJgw7YhSjOBfvIiUByyyHClGbinBnEoYgQEWMDA/1pTrkeQalIg93jO/dc4Acn+ydc
	 9p4QutMLnW5Ynm31qc+TLoZAAq/w9QS12fsNE+xb2TOjfd1t5Kh5DcJgJLqSgqF0ZdzRG
	 NGaQ8POPIu7EiWyUnhtku2ZsuDZ0j+HNt6xNG8BRI+wbRIE/0lY7JgOTECF8KdYLtuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
	b=JcSTH7a9Flik3c9TYqfDiN5S4oYn6kn+XETSweuZ+G21/j+krH8BtJEIhJmqLyeS0Qas
	 +k08StftxoFsMM8hIiW7LH3Qfym1PevqNzhio3wEGxA/2QvOmDN/ga8+lSsbUdI7NKstJ
	 qbUMgtsVQP59ko8p4a1uJkoVK2GiKHOwyi5lLHYhJyzENztY4VYwssos2uiIBNckwwfkV
	 R1CQFwNsHF1Dbx3PHUq9pkMgkfn1EaShSUp5E1P47+796TaPwqpYNUOldTwMik6sfOMzz
	 DQcJKHdwS2HeFI3BIfsvKJkpiXRfrFgYEXcynC76GRWSgyYxuQOJxxplQln8MuA7BRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlT2CvKd;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1344A606A69B
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1344A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlT2CvKd
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce175672d40so857966a12.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914828; x=1797519628; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=AlT2CvKdAcOrtdOOtNsw7JJY2374lxhwaEfReMu1im7lnzuVMCo4+DosLIbKLPkVL6
         6dMCS4O6FVzQU9TiRUEvUKXns9agrcFbJ6KZU4S2/BNOa87s4l9pekSlhIo5oLjiPhWL
         LEK9iMJP7ghEk3TYbSliDYuwarPQMRNNdA6T5AHlcq2cIDBj7ZSuE0WUBnMhee91dN8u
         rsgcATU2ZGsxyOEMvcMHdGWSFjjBRFNsodsrZbebyBLs1SljuN1HuMUw/IKanbNTNCwc
         zfmetC/Bg5UXbnRbmejmmyG94fJKbgxzxmI6GHyPly3ZZweNPn/Sb07Pr3hGd7CiAeBw
         KbiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914828; x=1797519628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=NH/UXsGvFdE9gwLHATz3rwu8F0DzKROPNe85Y1NbIQvK6MIbs6bxYFW9fodX0yL/QV
         Om4il3A48MvElXyeKr8PQwI8FgFaoqGsU3a3xlwUubigI7W5geE3zCoXQjm8iY3kCxB+
         JijEVthXv39oVr2SeyicKPQOu9f1+by2vnYaLkKAbRnr5XEtibG6eawDaTJoUQKMh/0/
         3ekVW6deo0Q5nhu/FlX50TGkZvVSq9pfmiT+UVS5pLrAHYGVDoWP4J6Wlj76HDqlDMRN
         NNlx5cA4+L2kVAUHHYCcvduRhN2o9QuLagyAasa73O3jd3Sp7QOUil3SooK4OwfbiHu3
         lHTA==
X-Gm-Message-State: AB4q+uF+GTJI0yTc4ItZQLL7kedHBcDgVEQVckW+Nmf9UTKHYt5KFtDS
	y2BCH6UXNP7WSjv4Weag0D1hwpgifk18S7dvouTZV9+BueYV9pxWKTQV
X-Gm-Gg: AZFdTZcFkaVOJ/qFo8AYLvkROJEYzh8hbPXMb6HHnlh8/SEO5NILYBYAbU3sBk+axeY
	Clt8Y1Evy6BdlUTkFpu79EuHHmFcRWslmMaS3KJ+/MgivZ66XC6WezLPCzcW6EhKRRfb4z//86+
	lb2dUKOeL2aavX2aoadn4lpxjHByaS9jhesVmW1fdS0BR+b+tB5tIhc8Li9wjksoUbj0YmiYGqA
	fJILKlsSijD28g8hV0XYUbnn0cz5fyqi/7OvDo5Ck7onBZYiiiE8aaMzWOIWE9nsBBVGF6fcEnP
	GXf9RR/l9JrJ+d8wBIexLhXjm1Layce26JTYqaF1/qy/+aX1aHyhaqcHUlHNkRW67hnCUTSmFti
	tH6sZbGBDQDyz8u4B1+yQsXKGwMozIWCRPBay28WF5i/HDe4hC9ySnj+xkJ82FiEhTb/w6b1C1e
	u7EnPp9A6jzOIeo9FfdOLvJGlg4Hg3hIO2jgIucoQbJWl+Vljo1n88OZ5riAM50fbZM0FhCKkwg
	KaLJQG1CsRi27HVpBitoqBSfBSHSvu2BzLDKLyMUyo31DYe2pW8l1td1t5ohdzQ+yluj7/xtwTN
	SxPfVwB8Og==
X-Received: by 2002:a17:90b:2e84:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b86f36a62cmr6382994a91.55.1796914827095;
        Thu, 10 Dec 2026 07:00:27 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:26 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:57 +0800
Message-ID: <20261210150003.853955-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its
southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
range, which is wider than the BQ25703A's, with a separate const
condition so each part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..2324cbe81040 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +62,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +80,32 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
