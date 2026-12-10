Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894418;
	b=ZAkBuq/r0AH4H5GptnOvyGJqKQqHOYEi3mqyBk9tpdS26QCylrhQAArTJSwOYrRJIfrG
	 ThVYybcNj/yZ15M3TriUSLt8OdJ7ltbSx2qDoiFOF6ciBESxU00j8451B4Wb+faUNayv+
	 WugIGJ+xbzJzNrk9obCCKrPQGJgfsJ1jAkRW5wDAiILgjGQJE57rp7uhgRLWK/Dt1fwUG
	 0DK4h8iKDh99S5aEusHXmQw2zKq0Tvuz/bgxrE2Jm09iFrw3d7IXN4c3V/KjKzeqoRpvE
	 tUyGRr5NGURME91wCsVDe4iw7OwkDKw8ukJPITsmzacCJMfB83JRucE/UX+Zl/GSMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vFDbhDomFG3hyAB/1qk5kER3f0p9wIeFsypfWDfGmJU=;
	b=nON6T8DC6Ws3YvlkTs1u8UDHucrHAYDV3w19kYcK8y+ffv02GpsxkA8ewHv4MMpXw9pK
	 NVkwk7KmltDiluPVZzkPwyYZ7CQkaeRZwTXs8SbcP4NOt22x+t79qFFrJgACH3JvkkSby
	 GQ4oW+xNRf/7bRjee70wWcm+rAvtw+wWlHvwIzgDlcJm0XL2qiS/cA/QN5l6JWO/VoBak
	 /5EDo3r9VnDg9BiZ7XmMOX8bBeCa1i1grK/qH9rhcjjcz8eoARX08RkN7aCbPa4sU9xcW
	 dFEnS7MYU6Jz2j3h1Egjifhwkh2SXxOBCWZ7F5HUvimrsHb2wJLMIP1nS5j0y9Qj1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDtmryhl;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A51606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDtmryhl
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1168216b3a.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894418; x=1797499218; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFDbhDomFG3hyAB/1qk5kER3f0p9wIeFsypfWDfGmJU=;
        b=GDtmryhljRuCU+C552+WlJmVu94wLj2reeB2IQoYZRYP0S8gMLgAFCIt6+Np8aa+bh
         nhvo10EZI+ESClyP4vUdkEGQhw7zUE+aWJawmbKDp3DRzEMQoUCBQ/jVnJm2gaFZzP6x
         HKEoyLdpb3V7ROqst7I5QYiBixJs/NaRZjdFOKDqAos7ogrQz+M79dQweM2B4W93mJ0L
         OBw++I7ynUH9BW2yCNNQWh68MXQVSibdx0kuMLSgKYU/2lH0dVe2F3U/zji9gjU3HkLF
         pI3ZxDV52BFfAr7tdvAdwxo3ccXAbs1qqazL5yas5iXZn0wtXoC4gXDgpwlKv0JrDuVI
         eHxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894418; x=1797499218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFDbhDomFG3hyAB/1qk5kER3f0p9wIeFsypfWDfGmJU=;
        b=zYDx0NFrvKTlxhN9kQFBu2KzQVYStRYj8URnzPi6N+Hjie98gbOyMiD3NsdEEHP1z/
         14X+E3wRW6wMYEGoM5/pCw3PxlXsEKpzirK9NFrLQwXZy5uF9GkJMTuF9SyJ0z26a+t4
         A/ZDqRZP7ZMgxyWCLnB3oCZtJ5e1kkMpYEN+F/cBnax1fduh6nnv45v84fQcGoUVFFmG
         U5cZV462+KOO8J/w5v5nY2iOzZH8mA+67NJhbqEoGZZ9doCePm8xHE2r1b2G0Ge+qj1j
         xVf8ri4oeWs4mHrQUgjZBJFGtzoApAODLRhPXlpFqMQC9m2sX3FVZVPvAgLMkO57hGOZ
         kAxA==
X-Gm-Message-State: AB4q+uGHEgDJDS7DFIxKqTvVdFo2kiL9XDAjgLk0r7AnqfMp7LWHUcSQ
	1GgMvhEQOO3wzejTlTWDlioHDem2OneklVm+j9f0mK8VDgLLk0G1tg3N
X-Gm-Gg: AZFdTZeDoTGpZDh0AzhSnIFrcValtg8rFvHjBv67TaRprvvt2JtGXXeaxFW7WaI+k56
	3MhEvHLdsEnDxstDifs28mGGWXX8gqEkqa57v1MO93j0hBEJVvBwi7DDlB6x6k04Z2MuJmCjsFz
	nBArlSlXF/FK962XNEtXawPfPuik4CjfPdKGbhv5bdxFRWZMXZvq2yZSwq/QBeiIXyEJ25X7usp
	cdU75Iq9kwMwIg0C6chXNp+dvcxf0x2WaTohnmQE5r5QA7SYWBXHR704ly0ekh6TQULnTheCPID
	5+QztLMRA/WXOjnN6qjYzDYXxbCL2YnnEPQvdnqQUlpYa3dDKZEvUSrFQumb5WR7grFzrvCYFmQ
	sQ/bOwTR0DRxeF3LQmpHGUJ8HtpIxwBnvIiENLyhlWdJu2S5HcYEjl8kfIBWaWQ6wfmDZEjLqEp
	RIJ48/68lVT/k0GbGtQ74UMYKu9i8VBUvUSq06qjuiKKs2XcLDMvNhg8QL7cY+xkBTn7FysKIJ6
	zR73XoS/RQPJL1TfOP3/YbH6jgEgJ8fGdF7pY9W1DZatJvh7jQDLTBB6iuDqMn/TOn0FWPy24fl
	Z3+q+MVBmjGHRVSQJFjYlEWWeVjrr3p9h6nvR32nsG8kY/KijmBZz1VbPHW8j66j1pRZnIM=
X-Received: by 2002:a05:6a00:1c8e:b0:8c9:4ad:abec with SMTP id d2e1a72fcca58-8e4ffbc0b4emr5537402b3a.29.1796894417853;
        Thu, 10 Dec 2026 01:20:17 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:17 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <a0282524688@gmail.com>
Cc: mfd@lists.linux.dev
Subject: [PATCH v11 03/13] mfd: nct6694: Ignore interrupts without a mapping
Date: Thu, 10 Dec 2026 17:18:03 +0800
Message-Id: <20261210091813.2572606-4-a0282524688@gmail.com>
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

The return value of irq_find_mapping() is passed straight to
generic_handle_irq_safe(). If the device reports a hardware interrupt
that has no mapping, irq_find_mapping() returns 0 and the handler of
the system's IRQ 0 is invoked instead.

Use generic_handle_domain_irq_safe(), which ignores unmapped hardware
interrupts.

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
- New patch. Use generic_handle_domain_irq_safe() so that unmapped
  interrupts are ignored.

 drivers/mfd/nct6694.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694.c
index 8d5a6f6a7143..048de767e543 100644
--- a/drivers/mfd/nct6694.c
+++ b/drivers/mfd/nct6694.c
@@ -227,7 +227,7 @@ static void usb_int_callback(struct urb *urb)
 	while (int_status) {
 		int irq = __ffs(int_status);
 
-		generic_handle_irq_safe(irq_find_mapping(nct6694->domain, irq));
+		generic_handle_domain_irq_safe(nct6694->domain, irq);
 		int_status &= ~BIT(irq);
 	}
 
-- 
2.34.1

