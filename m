Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065498;
	b=o1lrVELd3AN3uXrCU8mh3uC++Yz8SM1H0/2EqjIkPRlXe7IA2ZdBukhwp/XJeaGPsIyk
	 43H0o46UsMUGUQTUir/0hF8s1zYbZGv6mTrZwDivo6r+b8nr1Lj0AQA2B6p7Se9o++p5X
	 faWfUg7f3nQmM6Q8SeJ0v35PakFFitlT/fiqE7x1SOtRw6Jvdzilh5+O0XBfEw56eWbrB
	 KmbzK/wcouK+rei/ja08lFJoVUXRS2o6DSdGn5S9Dz0RiXqnJubTsTFvzK4WhFVYPan8P
	 kLnebyDEgrKXTFU86tuDAreIDTjkVVwNn8aWWtRvEhab4PUNJ2xSkjsj54YU9Km/aZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
	b=Ur/OnS257BmUPIbNFMRVGTjU7hjfCiB7bx/kNwk4GZdU8J/oNa75QBolCF5ae9Kd83WH
	 gulDit9MkmlbSMr3z8EQSHthXUlVeBT9Ijflx8artqHO7amU/tDdvF5RqHh17ws4H2+z6
	 1O65SflNMJDExzlGHGKNgXTAZ0N70SswPPt+a0K9d3kq1UAF7zUxPJezDigjfN52IeDuV
	 WKTlZi+onXXto9DGxygCOzuQig7ux0mfjrgjRE+IFXhwKFI2A2X5LGxqxq6q+6KiGXj9S
	 yfo8p7nd1yC8QatAV3d3JFvqZRigO7clGDEYr2IHg7YwAmL0+0D/klMdjmZ12/qe/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7qsidVH;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0AA606A32E
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 08:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0AA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7qsidVH
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso967086a91.3
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 00:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065498; x=1797670298; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
        b=W7qsidVH99ctjhXGYRNiE4pv5XXSWUet3+iDkzVOAAKHs+k9AnjJFTDp976wSYIKnw
         uduNY70ea+AkBnTrRk4N1ohbDFLRbX1SZv0oKgsO185YLK8JBiIYDkadJUKeDUCWd9Lz
         dALs/dnUgoFXysZzonBLW6K5zsniJ6gbitWFD5lqesG2QBuPt7VRktddyZgbv+WFl0u/
         RqbySvLf015Zzen082xTsLtGoI6mQRDfhF5myYvrW7j0U/cof0j/BHIYQibPyeqC6/i0
         K7sh2zS8/MkPd3saezYWR8zxZRf448R0IgH46NT12NDqax5gm9Ig2fCrNqvlt8U83BDv
         Wl9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065498; x=1797670298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
        b=z50UmH/8fXyLk/477M+9E7+Vm3K+omOg+2kHQnjep1tK0+KDnQ/PfgOm1M9gJE5QBr
         AZCcPpgCfqfb3b6Ks7Kvd2cSb2gg9LoFC1jf5XCBJSoaMp36oNVUAlH9kuaXycwes0JB
         cEvu53IHqaHFU0Y+cGHgdVj1ONPdHulvZwIVnqJ6gmc2T2PkhXNvrpR052Do+GwBvKFh
         juzb7ERCAF+VGtzhuy8+O6soDBb/832XkoTVJS8jvSZNPgpdK4TmEWfLjFqUo/Qxu93U
         YdNEvdRMM2cgkYtr6dhmJEklE3rlCiAc8d9WX3iKQEz94HCZqdvZRwdHbud0s/tz7lXO
         LlKw==
X-Forwarded-Encrypted: i=1; AL+hErFTC/S2H/mCdLhTDd0DsiojzW+mrAIRgWMWmqAkd9kiV/fWR/jSxxJbsxulh0afu8BYpC4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHex9t7+iIPg/tkE+G7KWJxn8sIGV+BsjUegsG5ODuBr1BXmiWg
	9Ng9i4/pvLkUYY79ApubeXws8k42+jX36QW+tAaUmRwHqzqJDm/fCtvU
X-Gm-Gg: AZFdTZfXkiDimrBWcDWnCG1MGa7OoogmfALGBse/2spA4wTaxc4yJ5JlpR7f+fvwoYW
	rbhv01rRx07qoJd8VwMOS6esf7awQWCX9jON3cjzss7e7yyBgaEmlorNAw4X5GXP5Vxr0ihSI7d
	3gqvScsieMeUTZtP8TMM/dHtkwya/ong5QALxH1+0928JKhE7n3Z3aJHBLADEK4kVAWL+B1r2Hl
	jS0pkx2NEK5d53yM9kCYeBZKNMdRD3NImtSZGYSIsn6ko057cIYedYXKW68k5s6IqstI/1036Yw
	1bA/21XFP5xgiitPscy998AL8rMIyc8AhEMZ+cj3DPiqmBo6ZDwVxa4KM58/Gl1cbBGtMZqKJ2Q
	eWNnJh7mjvZKq1H4P2lGMlo9yTaSZtwtzmuyH4be2JLcIuL9nQeBiJBNYrnztEzGrQdmGIBRZp5
	q2YqoGoRPmngEnZLHtbIGEGFRx0lIu64d7bK+ujF0B4uODWql7gt58z1ECVN5v0QNBYc+evTBde
	9Tc8nHYioRkkh9ICYtQYGKdwJQ+jBosuCICBOyyVejY0HiqYY6g4Raj5IzLID5wFhNmtDhJm5pR
	7EUZ07+wu7nIr705x4LcqajiVmIcPI9K9cj9WmGY
X-Received: by 2002:a17:90b:5348:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b8e066ea99mr919700a91.24.1797065497675;
        Sat, 12 Dec 2026 00:51:37 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:37 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 1/3] spmi: hisi-spmi-controller: Use raw spinlock
Date: Sat, 12 Dec 2026 16:51:16 +0800
Message-ID: <20261212085118.67875-2-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The SPMI transfer lock protects the controller registers and the bounded
MMIO polling loop used to complete a transfer.  This operation is reached
from PREEMPT_RT atomic contexts through child PMIC drivers; for example,
the Hi6421v600 IRQ chip callbacks run with the genirq descriptor raw
spinlock held and access the parent regmap, which forwards register I/O
to this controller.

On PREEMPT_RT, spinlock_t becomes a sleeping lock, so taking it in these
paths is invalid.  Use a raw spinlock because the critical section only
performs MMIO and never sleeps.

Fixes: e562cf3aea3e ("spmi: hisi-spmi-controller: move driver from staging")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/spmi/hisi-spmi-controller.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/spmi/hisi-spmi-controller.c b/drivers/spmi/hisi-spmi-controller.c
index 122140b97579..e9476ee631cc 100644
--- a/drivers/spmi/hisi-spmi-controller.c
+++ b/drivers/spmi/hisi-spmi-controller.c
@@ -75,7 +75,7 @@ struct spmi_controller_dev {
 	struct spmi_controller	*controller;
 	struct device		*dev;
 	void __iomem		*base;
-	spinlock_t		lock;
+	raw_spinlock_t		lock;
 	u32			channel;
 };
 
@@ -147,7 +147,7 @@ static int spmi_read_cmd(struct spmi_controller *ctrl,
 	     ((slave_id & 0xf) << SPMI_APB_SPMI_CMD_SLAVEID_OFFSET) |  /* slvid */
 	     ((slave_addr & 0xffff)  << SPMI_APB_SPMI_CMD_ADDR_OFFSET); /* slave_addr */
 
-	spin_lock_irqsave(&spmi_controller->lock, flags);
+	raw_spin_lock_irqsave(&spmi_controller->lock, flags);
 
 	writel(cmd, spmi_controller->base + chnl_ofst + SPMI_APB_SPMI_CMD_BASE_ADDR);
 
@@ -172,7 +172,7 @@ static int spmi_read_cmd(struct spmi_controller *ctrl,
 	}
 
 done:
-	spin_unlock_irqrestore(&spmi_controller->lock, flags);
+	raw_spin_unlock_irqrestore(&spmi_controller->lock, flags);
 	if (rc)
 		dev_err(&ctrl->dev,
 			"spmi read wait timeout op:0x%x slave_id:%d slave_addr:0x%x bc:%zu\n",
@@ -224,7 +224,7 @@ static int spmi_write_cmd(struct spmi_controller *ctrl,
 	      ((slave_addr & 0xffff)  << SPMI_APB_SPMI_CMD_ADDR_OFFSET);
 
 	/* Write data to FIFOs */
-	spin_lock_irqsave(&spmi_controller->lock, flags);
+	raw_spin_lock_irqsave(&spmi_controller->lock, flags);
 
 	for (i = 0; bc > i * SPMI_PER_DATAREG_BYTE; i++) {
 		data = 0;
@@ -248,7 +248,7 @@ static int spmi_write_cmd(struct spmi_controller *ctrl,
 	rc = spmi_controller_wait_for_done(&ctrl->dev, spmi_controller,
 					   spmi_controller->base, slave_id,
 					   slave_addr);
-	spin_unlock_irqrestore(&spmi_controller->lock, flags);
+	raw_spin_unlock_irqrestore(&spmi_controller->lock, flags);
 
 	if (rc)
 		dev_err(&ctrl->dev, "spmi write wait timeout op:0x%x slave_id:%d slave_addr:0x%x bc:%zu\n",
@@ -298,7 +298,7 @@ static int spmi_controller_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, spmi_controller);
 	dev_set_drvdata(&ctrl->dev, spmi_controller);
 
-	spin_lock_init(&spmi_controller->lock);
+	raw_spin_lock_init(&spmi_controller->lock);
 
 	/* Callbacks */
 	ctrl->read_cmd = spmi_read_cmd;
-- 
2.43.0

