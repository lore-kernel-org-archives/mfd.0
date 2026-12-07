Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633494;
	b=Bsg2+NdfAOjrS7JANadEjJFZo10VWyKtHr6KlGLHBeNptTxmd2xOdqISuwzqkeTqIsgC
	 IK5iVHqhoi8WSJ/CWB3X9X3PLhKD7OSIncVBGWZLqhlE36PpeASJg5T4pj88q5lT0yD8w
	 k4VdeBv9PpP5DvcQ6Ydqism78FZNusPidlQHEZtzuGP1pdyi9qo1HPWi4U8LWlCyV7SQ7
	 Q8yyotUh7VhcQhfOWvAkozwh4BsDIB4MUWe3O7FATRtcVFCTyb+Q7R7xAcoYNVq3TZt1F
	 +GD3/6T6/2Q3dgLo1YjlkEU+7KTeuYXLS6fK+B2VCgD4k5MAX2VPI2r3CcnIUSExBKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633494;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jArqZ4qrHgsr/Pl24kYBEWU6+KhK/TapFro9IRL/aOQ=;
	b=SCosyYMYUN6kO0b10PYOpXtAWd8rKYp32shusAUtmSYc0WpiYp1KQnOgvGfQYJNj96kC
	 MVJ5aCrBekfkT1RuNZgYFvV5mJ+8KPwjnXTp9XXk4qPxod47YiwaaZlYvSRcKTyg7/mRC
	 cfmQR/KLdpgG5xJ8Eyet6MoutkMmYsETsf66S0Kq/snaPBJwdmxKiG4Ymt2NJjWFAVR2u
	 PIplHIFqXqdq6RrCvxaaDFK/57hpGrEfmZCpmlIB3p/KwthdPS5OwskXuoEu7i6xJHMMS
	 6KAc5MjsbBWyNaSb2xIBMElrc1dM7TnvPRasrnAthw5YdIBwWpAJ0cfJOD/Rp/mLLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=ekfd7UIB;
	arc=none smtp.remote-ip=91.218.175.19
Received: from mta0.migadu.com (out-19.mta0.migadu.com [91.218.175.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582B9606A321
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 08:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582B9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=ekfd7UIB
X-Envelope-To: mfd@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=azRa8NJ1brHTtMXoSWZvDO69PvAeXhVjLpnnYMYcNMk=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633490; v=1; x=1797238290;
 b=ekfd7UIBIq4AfbIojSTIsjZFljQ0lGNYAXbLrYMwBRHzVsONsmH7ulYJLOlKO81RsXhzqp/f
 v8pWqyvpTXlZM8A6GH1o7145StWX+dbyPrhyRoQxHMcXKz6Q2sxkMppgMdnFGdosV7Q5uMTMpCa
 BUCI9t+Zys4/ldYRK6gPY9xypQgqHjOusduge1w2LGvmY7T62+Z4FydrUKg6KA0LD6Ul/+e7FuF
 NX4X5ORKLYhIwp1XsaTXVCBPqcNePy+O3D6PQiRIyICO8ZkywTe5cPCWAiJmeY05oXeVcvQltS1
 5/HWlaBKrKLm0G3V1uIsAl8daeTqABMyvFvGq4TjKADqg==
X-Envelope-To: mfd@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 819023c7627d1a45;
	Mon, 07 Dec 2026 08:51:30 +0000
X-Mizu-Trace-ID: 819023c7627d1a45
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>
Cc: Val Packett <val@packett.cool>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: mfd: qcom,tcsr: Add SC8180X compatible
Date: Mon,  7 Dec 2026 05:50:36 -0300
Message-ID: <20261207085040.152124-1-val@packett.cool>
X-Mailer: git-send-email 2.56.1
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

Document the qcom,sc8180x-tcsr compatible.

Signed-off-by: Val Packett <val@packett.cool>
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad..8a4f0759ff4e 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -31,6 +31,7 @@ properties:
           - qcom,sa8775p-tcsr
           - qcom,sc7180-tcsr
           - qcom,sc7280-tcsr
+          - qcom,sc8180x-tcsr
           - qcom,sc8280xp-tcsr
           - qcom,sdm630-tcsr
           - qcom,sdm845-tcsr
-- 
2.56.1

