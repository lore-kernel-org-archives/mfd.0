Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151966;
	b=3odyqnE2W4ADiqSZeaRRtuzGQB2zwHnEBHSdh7po/LRKWLpx3oAHquvGVSsRtZV1NrUj
	 O1LA1fuxwusCsn2EYlGdL3x196kI8O1B2l7XpNOvz+72QexSuRFWKbGCuIIFfRCvjomEX
	 hcg+GStq+SWHLkfCcWhMzpnqAQSk68gIUjDJkbfiIko6/QEqvTTV/aYOZYHHd+kmavh+A
	 EG44bGuxQ0JMAEBfFvEKL6/Tq+1z1UvWNQvK/lVG3PYk+oamzGgP67p9N+sABZXpol4Js
	 vjV0Lu+g/MR1uDgANUcf0BgLFh0eMQRm4+PqHxNWaJHgFa3cmcVvT2Au0BZJM+RG82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DPZnmPAo4gDBTEK2s9AlVxYOCDVCaF+Fz8zVsa1jMIw=;
	b=cuPXopCyqbN7kbRi3G8TIXsiGNBIMX4YZTw0kiId88Oh5tinVG7HnJ2ptJzLwYtRYbtI
	 ytzz1U9xs3jXMHbZsfaBxzh2CTjGyj4EylmhLcS9QXC+SG8Iv5JMSHfZk4fDvNRM3G6fw
	 NPoIJosJAbYp9XmS63efnB6NRkIrffR70QGXPQh/FdHR8D2ivFt687Dk0C8QX5a1yWi1W
	 hnVTvfhekZk6mooHWLN6q93R80j1pWXg75mrLiDwZaX7+B0Ex22NHj4nalnX8Ba4bCpDM
	 SKJqN1fzLzQQwyHs+0YJzXOCfqILeCUKs9fVCBoYL8Qfiy3n03drH0zOs245wocvETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1k9rZs0;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D973606A31D
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 08:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D973606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1k9rZs0
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2614501a91.1
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 00:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797151965; x=1797756765; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DPZnmPAo4gDBTEK2s9AlVxYOCDVCaF+Fz8zVsa1jMIw=;
        b=A1k9rZs0fI47khGyAIXQd0F2MAa2urbJvyJrG4zBddlDNTJDJAcNmHOEQUF+Xqt10y
         dTklfNjeBRDlUXrWIgDQ4Alb6jIoqQnPbeKs6WFlEqjXAqSMe+t17bpVGCdvQp5ATBjJ
         jmSQR6AYJEvfTt73y8WCGaYFvAMgyQFNHpWhF81/C6ZzIjUpyRkfE8syjlhLlr0/8xgp
         j0cl1VBOOo98wT4TBX8lQt04WZzNC8i6N6tYHqTTBgF796ImHvNwH1+oRfo2lwcfXSNX
         gURah2YH/MUYRavt/K9uid+n3NLXNX9TqLfz+v1EYjal4X1KUhoE5SWb5MmnXEdfMYJg
         M3zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797151965; x=1797756765;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPZnmPAo4gDBTEK2s9AlVxYOCDVCaF+Fz8zVsa1jMIw=;
        b=aoH/muCAHlge+Kx0kG4lXtlVNFL0ayAmPgizPPve39GwArPBOJWtAVKX063m31qrFQ
         9R+EuOj8Ph0ejstSxsExN1n63DRMRi1bua7T4mTqomp0u8qalpwaQ9Jw9KzJ00dhgoyY
         6lwo4fLha+IzErlE5443gNNAWW6VqY3rLA67aYZ2JTSVAieCx53jEk3nHGOnT2xq54Xz
         kLvAypqXyw3F1OU8KdQUuhgHS7py9sTEsK/g6Kg7IeHRdM5udWbGZu3Ap0P95+IAr9VK
         V2Ib+qp4VuZtL2Q04FeFGq6mCwsJW+fgYasJztC1Wcy3KGadkU4La/IE8Yi24MxaFFqu
         z/CQ==
X-Gm-Message-State: AB4q+uFL1n6KtMgHrqEemm6dkMPhYqhR2Yjc/fTyFIMNnCV2bhd9f+vq
	MUNPRufo9ZGR50IBPE99w3ZnwR1hZfN0vfdJMFE6NCTvtO3DxOXp6g7s
X-Gm-Gg: AZFdTZffCenXhlt+wXeaFlSoWj4Wx4HRadRRcdIJCn+xhpO5VAjBDYx5PA/pilR/uyb
	7WZUVKK9NxNRAi0Gv0TyiyQW6dyue1KgDu+6vNjjqfbcH6dUsXeg+SZTUXZfX7IVd+VJ4qhOSR3
	dFvZfNKj1v9AfTasmrmFt0HIalDROB4Mq/yKpovzJPGXYCqUJmazkNOjj0ld5xtCwNQ0Z6dZMS/
	BVSVS7UNXhoJkhmsuHfr6G42Ll/RI7SQrkEBnyd6DSk9Dgd9e5DHwcU1+mpd1hS3/P1mQU6+xHC
	LKG9UqcKqS50GaMCeYBglKoym2O7OpS6JkNzJaP0pIgJVP5J3VS4MZXMUsb91kOlUD9tqVo2CM+
	RUhmSj7IVYWNjYIxKBymqXk62RkRVnSB6LzcB43mAMeyNQfS5KL+DiVabPQHZxxm3BycCQRvaao
	+gwpiS7k/jKr9/gKlDWKNg6h5T3CdRKp/RGIKfBGHeLpxVkQucFQDr8o7vL/QGYRK5sF0aWAN7/
	DwSJfNiOHG9Azsz0z7Foci3cUVo0U6eHbvNVrP5YPd0ZGIbIzL3783lLrOS/pdC60g1t/IVUBdq
	45iqRM7EcIHRFq7p0WP2hI/ADzjZzx4+pRYxAhd6LQtykJeiEC/KIWx6lw==
X-Received: by 2002:a17:90b:1fc5:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b8dd5e4486mr2190284a91.2.1797151964630;
        Sun, 13 Dec 2026 00:52:44 -0800 (PST)
Received: from [58.206.202.11] ([104.28.215.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm7591548a91.0.2026.12.13.00.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:52:44 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, haoranwangsec@gmail.com
Subject: [PATCH v4] mfd: stmpe: Disable regulators on probe failure
Date: Sun, 13 Dec 2026 16:52:41 +0800
Message-ID: <179715196167.11240.9292514264951889089@mail.zgclab.edu.cn>
In-Reply-To: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
References: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Date: Sun, 13 Dec 2026 10:00:00 +0800
Subject: [PATCH v4] mfd: stmpe: Disable regulators on probe failure

The VCC and VIO supplies are enabled in stmpe_probe() but were never
disabled if probing failed later, leaking the enabled regulators.

Register a devm action to disable each supply as soon as it has been
successfully enabled, and drop the manual regulator_disable() calls
from stmpe_remove() so the supplies are disabled exactly once via
devres.

Fixes: 9c9e321455fb ("mfd: stmpe: add optional regulators")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v4:
- Rebase onto linux-next. The patch previously conflicted with
  c561dbffefb5 ("mfd: stmpe: Fix potential use-after-free during
  removal"), which moved mfd_remove_devices() to the top of
  stmpe_remove().

Changes in v3:
- Register a devm action per regulator as soon as it is enabled, using a
  stmpe_disable_regulator() callback, instead of tracking the enabled
  state in vcc_enabled/vio_enabled flags (suggested by Lee Jones).

Changes in v2:
- Track whether each supply was enabled in dedicated flags rather than
  consulting regulator_is_enabled(), which reports hardware state.
- Drop the manual regulator_disable() calls from stmpe_remove() so the
  supplies are disabled exactly once.
---
 drivers/mfd/stmpe.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/mfd/stmpe.c b/drivers/mfd/stmpe.c
index 879124d..608372e 100644
--- a/drivers/mfd/stmpe.c
+++ b/drivers/mfd/stmpe.c
@@ -1362,6 +1362,11 @@ static void stmpe_of_probe(struct stmpe_platform_data *pdata,
 	}
 }
 
+static void stmpe_disable_regulator(void *regulator)
+{
+	regulator_disable(regulator);
+}
+
 /* Called from client specific probe routines */
 int stmpe_probe(struct stmpe_client_info *ci, enum stmpe_partnum partnum)
 {
@@ -1408,14 +1413,28 @@ int stmpe_probe(struct stmpe_client_info *ci, enum stmpe_partnum partnum)
 	stmpe->vcc = devm_regulator_get_optional(ci->dev, "vcc");
 	if (!IS_ERR(stmpe->vcc)) {
 		ret = regulator_enable(stmpe->vcc);
-		if (ret)
+		if (ret) {
 			dev_warn(ci->dev, "failed to enable VCC supply\n");
+		} else {
+			ret = devm_add_action_or_reset(ci->dev,
+						       stmpe_disable_regulator,
+						       stmpe->vcc);
+			if (ret)
+				return ret;
+		}
 	}
 	stmpe->vio = devm_regulator_get_optional(ci->dev, "vio");
 	if (!IS_ERR(stmpe->vio)) {
 		ret = regulator_enable(stmpe->vio);
-		if (ret)
+		if (ret) {
 			dev_warn(ci->dev, "failed to enable VIO supply\n");
+		} else {
+			ret = devm_add_action_or_reset(ci->dev,
+						       stmpe_disable_regulator,
+						       stmpe->vio);
+			if (ret)
+				return ret;
+		}
 	}
 	dev_set_drvdata(stmpe->dev, stmpe);
 
@@ -1491,11 +1510,6 @@ void stmpe_remove(struct stmpe *stmpe)
 	if (stmpe->domain)
 		irq_domain_remove(stmpe->domain);
 
-	if (!IS_ERR(stmpe->vio) && regulator_is_enabled(stmpe->vio))
-		regulator_disable(stmpe->vio);
-	if (!IS_ERR(stmpe->vcc) && regulator_is_enabled(stmpe->vcc))
-		regulator_disable(stmpe->vcc);
-
 	__stmpe_disable(stmpe, STMPE_BLOCK_ADC);
 }
 EXPORT_SYMBOL_GPL(stmpe_remove);
-- 
2.55.0.windows.4

