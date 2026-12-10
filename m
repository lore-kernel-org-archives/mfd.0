Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894421;
	b=Jti6Fja7Ww6v6t2Sp9zc/gYY5V9xcNv4kzO97aiHyBJPbLGJ3ob6oKfW2Ol8TvR3SHYd
	 8tV4IlPNcnTGvzETvlnzzg4bUeMWZGpi9PukAEjob2dQdibTfzvn/yEte9tuSnjyZdU4h
	 /vMeVQ6xn9N8t5NWJsndQD+gzz8ycVb79SkYRaT6ZE1pYVFW9/IHul7pdJkf7Li8r/2x7
	 sJJ2yXah9mGuRq7aGhVsPQarRo2/aO06Jk/O3gh1KUEM39KhYj9srJlW9HEdzp0O4bpth
	 LcA5nHozqvhoqZOCDykFpXsX6jBNEPhrEIKy3kwD/9t+2r6GZIIif3Lf+9galnnq3ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zNxYSk0y2DECpUxvepJPxC17eShOpquI+rCNa1+dgE=;
	b=kJ8+tHcKJon6ujwEf7e/IrzQbpWMlcU4J5a+E3XfAryGYru3m34NV1x+Vx0HLUk+BFSM
	 KW/6Q1D1/g643963zwhF4spL/gFvNfottWN40gn+5Y/6MSBHFkAKbuHykLYyvCGWTAPAy
	 rYk1ypspCd56fyaAhmR08h9FYHZ5PVsQTLOHepUAjWxwfrhDx23vga316vQc+ZdmNFmPe
	 qbS97og3xU0g9XIsEafIyw6Iw1Kxw/V20gsVsLFCwSKFHF+eF0z8/uF6az3cVcaBHFAoM
	 A9vxgtUB/CSmFhdk1KMJPAfCcqdQ5JmLjVbJFtTxfi5Cp8I7dJjK5ZTr7tXEYIBvbhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmPlrjSK;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2643606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2643606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmPlrjSK
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so928016b3a.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894420; x=1797499220; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zNxYSk0y2DECpUxvepJPxC17eShOpquI+rCNa1+dgE=;
        b=kmPlrjSKTO+7GY6xF7eS9lQplGBlIXiYzJF/pE/BULjyAXYIBP4amBNV+TXO4t8uPO
         32TiaJUi8r7XESHoSAXAuIOumulLqhly3cXr6FQosYh2nUUJrSY6jVdsdaiWUalUbQha
         9YoEQrQ7+ZcnyvvPcmsNH1/ACcOHDyQarxG5FD1W7GjBnoSKvunREfA/90amNh7lzfno
         kuDWegEXwxDfuR+9yk2rrnwBc0ahXV+Tup1Mh4w17CimAmFlzY0glwR4Cd3qD8DPiFOY
         YDB1vUB+PFDjzKpP/uEQNn+VlhPqu0nhYSwMgVqoLhhmRQrYcWILiQxQRrrDV4bI6TFt
         E+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894420; x=1797499220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zNxYSk0y2DECpUxvepJPxC17eShOpquI+rCNa1+dgE=;
        b=H64dDBYKJIAtFRlJlXyzfWAqg0uXKn2Lvjj0mZZQrICmFMYe9SNSJMOV4qcMnQrvdk
         G2vIChq6zpHr/dSns/kVZE2Q1JNDE7dtxrXEO+UILh5OysO7/pG0dyz+0tUiBcElFruW
         CjxLY6dE3phFMd2nOueqG/Z6btWKT3JZUxTVZmbUn7X1F+HnWPAveHTDZ544w5FJ1oYV
         VS4Rbz0pwj1oTXpY3YLo/5aNdoQmJZYQoqXk03muCTWW+tlZYm9Ve4UUh6tOc6NUU12A
         5dG1+GvyxkOfQw2uRaHKHQlbilZek3S4skf/g5k4cqJUta/+Pk+Rd80ruja0o1EAdkzO
         eQFA==
X-Forwarded-Encrypted: i=1; AL+hErHR35DUh62aG7cfxkhqOdZz9PdDTlV/0hv0R69joyEwWE/JnbQBxzcajRaESL3z2opUn1M=@lists.linux.dev
X-Gm-Message-State: AB4q+uHioaiz8POBBYi/cCDLidRrK2c3v/Fx4mzRTOizZHuKDj/6+prc
	aDUciNOapGpLZSlk4MyPUKqb8ZzyX7NFnlA8ipzQrHM3diFWyUDvgLicWaIZEQ==
X-Gm-Gg: AZFdTZcclzAnY2piT48Qa3jLSyRPR82jHslag/9mXryFc38lxDuYQaM4x7TezI6Y4oz
	lKnBsnPlc2Vo9On3qoqI0L1zU1PQ3KUd/Op/7iM2jbiwqitbTPrE5Q/jvogyJ4SaTT6vwxoCNJ5
	BH0k4GCjlQh1VFH2WbvCFhMsj5UIK6W1rn/NLJEhW8nSuLasLk1bxE0fk3wEIOk5jnLtpQp3Mwo
	LunktWDFUOVv3rAuEZpc2XoiMy+9OZ59dvAJIxgcGzM89ixhoEU7snchxFX8F7dn3clkI6KEQre
	qj7SbWBCCuNSX6JT3Mk042LYYdvOoZAn0lEUmYgbQFR7tre6zcHK30qvAsWnWvKfwvSR2ExjCHr
	TAZqK15OA7yBTu8qqGNA2mTJWnOV+QYzLXZuLCeJL5qWONXgdU+WCUOvWnGifY4gXL0m1oDp51I
	z/XXuPEiTdk4V4NrFoz3qvst5JgKOYnIacMVXEQqatq//pbzZe4osc3u74cPoETDl0LAKsG5OFY
	bjKe4wB7WvLcBYrZQ7BUuQP4xlSrdhEsNKrfxP+msuJG8JCZ60Gljut707yBiQk+xgDkwiJnbc8
	8WZL/V3ZgUE+4WWMaITQxGEy/LPrjkPTfM/dLSkikT3HQ4dOUQLIiADVTTkj0WfD36RtmqE=
X-Received: by 2002:a05:6a00:4193:b0:8c2:5120:4218 with SMTP id d2e1a72fcca58-8e4f747b775mr5249658b3a.7.1796894419916;
        Thu, 10 Dec 2026 01:20:19 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:19 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>
Cc: Ming Yu <a0282524688@gmail.com>,
	mfd@lists.linux.dev
Subject: [PATCH v11 04/13] mfd: nct6694: Transfer data packets via a dedicated buffer
Date: Thu, 10 Dec 2026 17:18:04 +0800
Message-Id: <20261210091813.2572606-5-a0282524688@gmail.com>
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

The caller's buffer is passed straight to usb_bulk_msg(). Sub-device
drivers embed those buffers in their private data, so they are neither
cacheline aligned nor exclusively owned by the transfer, and mapping
them for DMA can corrupt adjacent fields on non-coherent architectures.

Transfer the data packets through a buffer owned by the transport, and
reject commands exceeding the maximum data length.

Fixes: 51dad33ede63 ("mfd: Add core driver for Nuvoton NCT6694")
Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- None.

Changes in v10:
- Rebased on the current mainline, which allocates with
  devm_kzalloc_obj().

Changes in v9:
- None.

Changes in v8:
- Moved before the refactoring so it applies to the original driver.
- Renamed xfer_buf to data_buf, len to data_len and
  NCT6694_MAX_PACKET_SIZE to NCT6694_MAX_DATA_LEN.

Changes in v7:
- New patch.

 drivers/mfd/nct6694.c       | 37 +++++++++++++++++++++++++++----------
 include/linux/mfd/nct6694.h |  4 ++++
 2 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694.c
index 048de767e543..6b8b951f0166 100644
--- a/drivers/mfd/nct6694.c
+++ b/drivers/mfd/nct6694.c
@@ -98,8 +98,12 @@ int nct6694_read_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *c
 {
 	union nct6694_usb_msg *msg = nct6694->usb_msg;
 	struct usb_device *udev = nct6694->udev;
+	u16 data_len = le16_to_cpu(cmd_hd->len);
 	int tx_len, rx_len, ret;
 
+	if (data_len > NCT6694_MAX_DATA_LEN)
+		return -EINVAL;
+
 	guard(mutex)(&nct6694->access_lock);
 
 	memcpy(&msg->cmd_header, cmd_hd, sizeof(*cmd_hd));
@@ -124,17 +128,19 @@ int nct6694_read_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *c
 	}
 
 	/* Receive data packet from USB device */
-	ret = usb_bulk_msg(udev, usb_rcvbulkpipe(udev, NCT6694_BULK_IN_EP), buf,
-			   le16_to_cpu(cmd_hd->len), &rx_len, NCT6694_URB_TIMEOUT);
+	ret = usb_bulk_msg(udev, usb_rcvbulkpipe(udev, NCT6694_BULK_IN_EP), nct6694->data_buf,
+			   data_len, &rx_len, NCT6694_URB_TIMEOUT);
 	if (ret)
 		return ret;
 
-	if (rx_len != le16_to_cpu(cmd_hd->len)) {
+	if (rx_len != data_len) {
 		dev_err(nct6694->dev, "Expected received length %d, but got %d\n",
-			le16_to_cpu(cmd_hd->len), rx_len);
+			data_len, rx_len);
 		return -EIO;
 	}
 
+	memcpy(buf, nct6694->data_buf, data_len);
+
 	return nct6694_response_err_handling(nct6694, msg->response_header.sts);
 }
 EXPORT_SYMBOL_GPL(nct6694_read_msg);
@@ -154,12 +160,17 @@ int nct6694_write_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *
 {
 	union nct6694_usb_msg *msg = nct6694->usb_msg;
 	struct usb_device *udev = nct6694->udev;
+	u16 data_len = le16_to_cpu(cmd_hd->len);
 	int tx_len, rx_len, ret;
 
+	if (data_len > NCT6694_MAX_DATA_LEN)
+		return -EINVAL;
+
 	guard(mutex)(&nct6694->access_lock);
 
 	memcpy(&msg->cmd_header, cmd_hd, sizeof(*cmd_hd));
 	msg->cmd_header.hctrl = NCT6694_HCTRL_SET;
+	memcpy(nct6694->data_buf, buf, data_len);
 
 	/* Send command packet to USB device */
 	ret = usb_bulk_msg(udev, usb_sndbulkpipe(udev, NCT6694_BULK_OUT_EP), &msg->cmd_header,
@@ -168,8 +179,8 @@ int nct6694_write_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *
 		return ret;
 
 	/* Send data packet to USB device */
-	ret = usb_bulk_msg(udev, usb_sndbulkpipe(udev, NCT6694_BULK_OUT_EP), buf,
-			   le16_to_cpu(cmd_hd->len), &tx_len, NCT6694_URB_TIMEOUT);
+	ret = usb_bulk_msg(udev, usb_sndbulkpipe(udev, NCT6694_BULK_OUT_EP), nct6694->data_buf,
+			   data_len, &tx_len, NCT6694_URB_TIMEOUT);
 	if (ret)
 		return ret;
 
@@ -186,17 +197,19 @@ int nct6694_write_msg(struct nct6694 *nct6694, const struct nct6694_cmd_header *
 	}
 
 	/* Receive data packet from USB device */
-	ret = usb_bulk_msg(udev, usb_rcvbulkpipe(udev, NCT6694_BULK_IN_EP), buf,
-			   le16_to_cpu(cmd_hd->len), &rx_len, NCT6694_URB_TIMEOUT);
+	ret = usb_bulk_msg(udev, usb_rcvbulkpipe(udev, NCT6694_BULK_IN_EP), nct6694->data_buf,
+			   data_len, &rx_len, NCT6694_URB_TIMEOUT);
 	if (ret)
 		return ret;
 
-	if (rx_len != le16_to_cpu(cmd_hd->len)) {
+	if (rx_len != data_len) {
 		dev_err(nct6694->dev, "Expected transmitted length %d, but got %d\n",
-			le16_to_cpu(cmd_hd->len), rx_len);
+			data_len, rx_len);
 		return -EIO;
 	}
 
+	memcpy(buf, nct6694->data_buf, data_len);
+
 	return nct6694_response_err_handling(nct6694, msg->response_header.sts);
 }
 EXPORT_SYMBOL_GPL(nct6694_write_msg);
@@ -315,6 +328,10 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 	if (!nct6694->usb_msg)
 		return -ENOMEM;
 
+	nct6694->data_buf = devm_kzalloc(dev, NCT6694_MAX_DATA_LEN, GFP_KERNEL);
+	if (!nct6694->data_buf)
+		return -ENOMEM;
+
 	nct6694->int_buffer = devm_kzalloc_obj(dev, *nct6694->int_buffer);
 	if (!nct6694->int_buffer)
 		return -ENOMEM;
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index a5ad7be47bf9..69e4652cf16c 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -19,6 +19,9 @@
 
 #define NCT6694_URB_TIMEOUT	1000
 
+/* Maximum data packet length the firmware accepts in a single command */
+#define NCT6694_MAX_DATA_LEN	0x3F0
+
 enum nct6694_irq_id {
 	NCT6694_IRQ_GPIO0 = 0,
 	NCT6694_IRQ_GPIO1,
@@ -92,6 +95,7 @@ struct nct6694 {
 	struct urb *int_in_urb;
 	struct usb_device *udev;
 	union nct6694_usb_msg *usb_msg;
+	void *data_buf;
 	__le32 *int_buffer;
 	unsigned int irq_enable;
 };
-- 
2.34.1

