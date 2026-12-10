Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894417;
	b=tASYf8LYfIv6MjUBUwaslJZp2gcAso28JypzGr5iE/NCLM2i48Q/BwT0Ay25PEBWJgMp
	 GNTE8eEiyuT2by7A6nyYUfi+VaZVAfwimabPu0BeCRdI/nqJ5ODOaVefLkRXVK7eXkRE3
	 WxW07UPO2dewKNTCOSbnkvlbVCrMGVdBnfFdSWcyFZs+vlUkLn7BoPfLGfUMTl2I0KeL7
	 27LyVg4PQTpSlLVZoDsaX8qPT0dXuvHaJU+PItrpFh5jh/f0tlP4cFk8uy/p2+oKhnrTh
	 RT8gqLpKQM+bA5cbl2GlnUb+gZvnF4W/Rw1W9iOzNns9JOuCx3UHftI7jYn4tOsDqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/342bct371LdMxs6DTx3/fXAtTmTQg3VP0mNdUFOmDg=;
	b=y9XKvf9o5cXjk6ipd0hetcShdCWg1ArG+8mAUkamRMJ/GowBQPmKa/X9tTH2Y3JzzaIf
	 F0VUc/M4xvMiU1kbNhiy7GAuyYvGupNCz14EvyabN+nq6twKirTKQd1PYwX02WeCWCS/K
	 j3q/2SmLVF4P+Vqt0pe3GCIdrvOiDyw1zxLaQbqqKW9IFNWJinHA1+q0zyndDs2+P1sl0
	 8XhsRl9tRmim1G2IG8GG68L3XByfeAzqOwg5o+apaIm6oB6hFPGyjwj9HlodaUIa28KZG
	 PA6o/zTZM0Z0avlyxdSapjPCJUVredhxq9VGRHmFJiAoFMzfqc01qp4s4b5GMvozUlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RlVK2amW;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF540606A33E
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF540606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RlVK2amW
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1621647b3a.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894416; x=1797499216; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/342bct371LdMxs6DTx3/fXAtTmTQg3VP0mNdUFOmDg=;
        b=RlVK2amWRXE1VdA+dAHLbP7MBHH5x6Vj66M833jFWLPDNVIOETUbi7AWzOe2/pSEjr
         NggBYqaKXhdv/dt0xos6i9sd8MwCx9b9gZIxVU7kEX/pmUkNTfI+v8IcWSP2UE3hTUGz
         dplP3bK3R4lzxYh9kn4F7PgMpQzK6p9Tp14E4aLzA+bkDavcGvDKyFsyf7iDfWHBXS7p
         AK4XUu5QeHh+hwDuTRisWwj1ZhjO/xDSPV5ZxIermZcNFj8h1nFoUhZWCfKUxfDqVjaH
         E3GdPdnZ4j/0/E5Hr/A7YUjRCzFIk3Po9O5Ch3NsGagiytS4i1eteYKd8GNG08beL8DO
         htZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894416; x=1797499216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/342bct371LdMxs6DTx3/fXAtTmTQg3VP0mNdUFOmDg=;
        b=uWEEnmXsEvpRXigjM/acwE3k70LVL1BjomFViOdYi67bdwWohdYK/jE/2MRpJUbgeW
         USzVaaIOEzuDuG9yul0pwvzSy9VDuOCKz9lsZawdVLd8weIGeub5LgYPl/3Ysh1MieLb
         86wpMFR4jLMwlNkjDTAG3i41S/1Wb6AlAL/I9QTlC/hWXkAHo2MSssT5Y0dNteSWHSh6
         X081Rs7Xgw02xPxmkts4w/ffU+t3Yb8qCCy0jTrvUljfmjQm4TnTsP3imARRIiW8jbd7
         2wHN0oCzymZVux6l+Rf1PPAxCDFOlp1J1+YWPmsDa7tH8IYkzIOb4NW6a+oak+XlKyTn
         aekA==
X-Gm-Message-State: AB4q+uHu0vMhtXz4CXuyC5irWk+avoyZSYvTNyF/bNWJ/+NMRSrlv2tO
	JhdGRgvvFYwn6bzV7ERyf3LLG7TYqYcKecjlQFAvL1FU3/3I76u3AOJZ
X-Gm-Gg: AZFdTZdAmTTmyPnTDPcH+X7FLoTleOrTB+vNz1H/qcwOxN2jviInsMboBbqtdntSu4Q
	HvBwndi9L9WFOmCo9S0ZguQb4ZkQcQqwQBFqVDfI40hzB/QB79ezkZascs9VRdcA5KbYCK5Z+t9
	hgKeY8I0R11PCK7DBZYoAC78boJ9bvYNAhyEobMXYoGPtoi/fRmM/fthZfNjz2gseNGfvkou7Nm
	MvEJv/QkYLZg7ecm1Rm9cURAXkuo2z6IT40ReZXv9/ffnuq8ems0Qq+U0qmXdBq3zh9AY/Wj4C3
	V7iW+fMzXjqoyyCkreAbhUbk9cxOh5ahc7Hh31fhXDbm1dzlVIaOgFK4y/Evx0RmJbErhyltZey
	ta6iuX86ZM+0qeU2TFJTgK11QRZWvSJmR3TX0+m+53R6yk3UDidueladPNj0rl92wVQD78UM8i7
	TfalAt4to9ccvDX0KBZaOu60yprTeq+eqQdHSoLkIUpZnPJ6GD1TS9pvnLsexJhgRQjIJc8Ec2/
	2DeuBQJkraq0vt8hgga58P5Z5pXnsx9ICdGlIGk+8gbK2DAAXh/L+Heok7WYGNWRFCu83grM2dp
	t3GHQ2V+KbpVnxaognbNdA9H4MopdEU5oVajbi4f3M5buWHEqJRscDKQzuXnY+zDKLas8T4=
X-Received: by 2002:a05:6a00:3c85:b0:8e1:af82:d3b3 with SMTP id d2e1a72fcca58-8e4fd476b38mr6033863b3a.23.1796894416099;
        Thu, 10 Dec 2026 01:20:16 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:15 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <a0282524688@gmail.com>
Cc: mfd@lists.linux.dev
Subject: [PATCH v11 02/13] mfd: nct6694: Check the length of received USB packets
Date: Thu, 10 Dec 2026 17:18:02 +0800
Message-Id: <20261210091813.2572606-3-a0282524688@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210091813.2572606-1-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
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

From: Ming Yu <a0282524688@gmail.com>

The response status and the interrupt status are parsed without
checking how many bytes were actually received. A short or zero-length
packet leaves stale data in the buffer, which is then taken as a valid
status and may repeatedly dispatch the same interrupts.

Reject short response packets and ignore short interrupt packets.

Fixes: 51dad33ede63 ("mfd: Add core driver for Nuvoton NCT6694")
Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- None.

Changes in v10:
- None.

Changes in v9:
- None.

Changes in v8:
- New patch. Check the length of the response and interrupt packets
  before parsing them.

 drivers/mfd/nct6694.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694.c
index b7088b2850f7..8d5a6f6a7143 100644
--- a/drivers/mfd/nct6694.c
+++ b/drivers/mfd/nct6694.c
@@ -117,6 +117,12 @@ int nct6694_read_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *c
 	if (ret)
 		return ret;
 
+	if (rx_len != sizeof(msg->response_header)) {
+		dev_err(nct6694->dev, "Expected response length %zu, but got %d\n",
+			sizeof(msg->response_header), rx_len);
+		return -EIO;
+	}
+
 	/* Receive data packet from USB device */
 	ret = usb_bulk_msg(udev, usb_rcvbulkpipe(udev, NCT6694_BULK_IN_EP), buf,
 			   le16_to_cpu(cmd_hd->len), &rx_len, NCT6694_URB_TIMEOUT);
@@ -173,6 +179,12 @@ int nct6694_write_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *
 	if (ret)
 		return ret;
 
+	if (rx_len != sizeof(msg->response_header)) {
+		dev_err(nct6694->dev, "Expected response length %zu, but got %d\n",
+			sizeof(msg->response_header), rx_len);
+		return -EIO;
+	}
+
 	/* Receive data packet from USB device */
 	ret = usb_bulk_msg(udev, usb_rcvbulkpipe(udev, NCT6694_BULK_IN_EP), buf,
 			   le16_to_cpu(cmd_hd->len), &rx_len, NCT6694_URB_TIMEOUT);
@@ -207,6 +219,9 @@ static void usb_int_callback(struct urb *urb)
 		goto resubmit;
 	}
 
+	if (urb->actual_length < sizeof(*status_le))
+		goto resubmit;
+
 	int_status = le32_to_cpu(*status_le);
 
 	while (int_status) {
-- 
2.34.1

