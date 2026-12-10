Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894433;
	b=dMtkq8xGXAwVbXPYsmE6nHuqwy4x7dl51WGO2URC728CxOOPgcBby+PA/zJNy/k+pm4b
	 4tkBWaKKtFGYT+NtFc2A+g3YOTPLlz+putC1p+azUmDV0v14+UsnlkumuND3SMslmwEcD
	 sNL0hLGnr8T5hanxIHCHFsg6/GYABdeYWBBNrrVVDk4gs3uGfoPgaaCipACfgg2enix9o
	 sUnEnKNUTrhGBXvo3suJkgUPSQknYarRpd4Hq2u0bnt/EFlCi1vTVRFEznqhREDuFB/La
	 shUowWewP/KhSC2DkJW/WdhIYfELIuGH/4Vgm4tORjSPBVi0Ibm9G+SpZ7QpPzULT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=US5dRs/zjywffXs0FABwKqFcgCYazPjMHa1p48f86xU=;
	b=cyQa76NcAZLUyNoe/khp3TLiHQAWNM5kwD+HwvUSu4UKz9JtG4BjPXkLUXmuzqg/finy
	 XxQnSnlY/+w4wauRCpKwWuJs5QTGa7qqUecxkByzxaA9xI23Gu1Xtoz7hZtuGVHwSrMiv
	 1IvA4fLAYZomGbCqkghur8FdE+AGHk0yuOvxZ0NrKcV9oOxHTOF+h1msNMwMuMZCl6eqY
	 Uz1shZxMUjNqOM6R9o6BrFa7h+dSNGWfd14KDZqvdqCFPTHSM57CAK/flHPOMyo0Y/WxF
	 3nxvuVnawmGZtm4yxoJcQucPReF1dSO5Q43/fJl/Ao+3c1iYtVtKbLAnXQ64wN/mPEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsuV9fm7;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A66606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 09:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsuV9fm7
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso1074234b3a.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894432; x=1797499232; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=US5dRs/zjywffXs0FABwKqFcgCYazPjMHa1p48f86xU=;
        b=YsuV9fm7cj48FeFH0cJ0Vf8qGF/7HBPSKC90U9qAsmAAtkuoDgxCzjyk0tQw4hI7fe
         HyJnMdVzqwu2VmNt4MiyO4VDrYZU24jAR2af6LRUxddrBMoxB7KVfdOINU6GGugHUFG3
         q2pso7Ak9e25yVdIpLhP1TK46C0qIXf+4NeKqNcPx2BTF5ZJPtEkzIkXuCQgOsTb2Y0I
         /jTSyPKtXLIYrStrqIWSOlFNyTTtqAjB9+OyGjbLycn2/YmIoWmOmeHHrc7UNkprJ3Hg
         FIxD1M0xE+V62XBnRxchXi3MXvDcEd1C5KZIUqLWDsqdEcaTJrMPamHf5jTqk6OxyzoB
         HMww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894432; x=1797499232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=US5dRs/zjywffXs0FABwKqFcgCYazPjMHa1p48f86xU=;
        b=xk5FeaN2gUHNajecriTem1CBe3atiDm/7nftD7/8Y5Q/AuutAj+VgcTD5EkLAWrrn4
         RJhRgbhuWKnL8ieNcL6J+0hbqIRX5mkqEMSCACwVGC7IQHVAomAz1CO57lyBxNR+nD2X
         s0SEFLqD6Vp2a1JQhcvZeeXdbFWR/T6+MLBsgSvYwlhzMwUG+ukIVSEUM8u0+CY/+yXe
         GzxvaPPtM1xvp+e1Oz89CMeXRfet2Y6Vo7FgEjVXCf8O2EFXMMlUO++PS4AFpVY2aMZv
         XJL7+4UWp0dMyG4XqSLaN00VMxgpF/nHIvx/zbRQuUZ0cQfqmqrc6U/HjikJW2CixQ9z
         CDhQ==
X-Forwarded-Encrypted: i=1; AL+hErHmM5vjIUeeYlHynH75L6I13JoIX3qqZI4LkcgRTkytajkk4WzEmAdkyFs4yXDlYKxEto8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH0Co/ZvKAaeHWqkZzMa+3uVaX8oHWjWY7VoYoqPDOT5Sbmvofu
	PgQatn9YLInfS6MfruBRaBVC47mzssITBVXBc14jxaagGsEJ/mKNGq30
X-Gm-Gg: AZFdTZeNHqOpFg3jMUHpsBIbpO6BwMSIFWLwxC/hGVhJa8qecK0sBVgj8DudX56kb6m
	B7XS0kV3uO2V5XsPaiFquRTa8drCdFHM94PHLckccf2g4ht/QID6R5ieCjV0H8B/AD2r/8tpqPU
	RuQzxbjRgxMs0xS/2yjfn/Xqnmt1Ye3/aAHwSYrAio8nNIUL2stTPBXgCNZEH0cYv/Zh9d/s4XI
	8/Gf6Aur4xm1otWJZqKfqkmRGUa261saEw0CatqrU/KhFqdPueVHmjdlC0kGbeTmzhbBJTrtu4h
	5E/e2MKYEfGVw6N8Z24gCJ5Fz4YsHVUmeEG9l25fbC+qhYH+02YfxXjOvj1kRLndrYNlSVHRk18
	CZxp11AJolmo4Ve/C/8n/O16OjS8A24ydaNcF/+AiZAXyGl9IvG1ugTtw5u5y5dKkjr0PRQ9WQt
	oYD3cV0DTqN/dziGvCXJi0d2DKNGx+F8OXCRDDZio0505QyO4wLGip/9retFsWiuSIM/Sy5nwJQ
	9zb+3KXQPqd8OXL5o+miU4nZ21PjYjny5TndHH7jnKraBAFDMpJ0j9ysUaYmBJfMVhKQI2ChCsk
	eSR2hpjYFAJ7v0OPwv/CrP6rDITPaDW7FTNsWLw2lXjl27Nw3wolosxwip9TiC0ib1j+akw=
X-Received: by 2002:a05:6a00:88e:b0:8e0:9bf5:186b with SMTP id d2e1a72fcca58-8e4fa80ee97mr5588986b3a.56.1796894432166;
        Thu, 10 Dec 2026 01:20:32 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:31 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>
Cc: Ming Yu <a0282524688@gmail.com>,
	mfd@lists.linux.dev
Subject: [PATCH v11 08/13] mfd: nct6694: Rename USB transport functions with _usb_ prefix
Date: Thu, 10 Dec 2026 17:18:08 +0800
Message-Id: <20261210091813.2572606-9-a0282524688@gmail.com>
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

Add a _usb_ prefix to the USB transport functions, tables and driver
name to mark them as USB specific, in preparation for the core and HIF
transport added in later patches.

Keep nct6694_{read,write}_msg() as static inline wrappers in the shared
header so that the sub-device drivers remain untouched; they are
reimplemented on top of regmap later in the series.

No functional change.

Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- None.

Changes in v10:
- None.

Changes in v9:
- Reworded the commit message: the wrappers are reimplemented on top of
  regmap rather than removed.

Changes in v8:
- None.

Changes in v7:
- None.

Changes in v6:
- New patch replacing the v5 function-pointer transport abstraction:
  rename the exported I/O functions with an _usb_ prefix and add
  transitional inline nct6694_{read,write}_msg() wrappers in the shared
  header so sub-device drivers stay untouched in this commit.

 drivers/mfd/nct6694.c       | 40 ++++++++++++++++++++-----------------
 include/linux/mfd/nct6694.h | 22 ++++++++++++++++++--
 2 files changed, 42 insertions(+), 20 deletions(-)

diff --git a/drivers/mfd/nct6694.c b/drivers/mfd/nct6694.c
index 98481911020f..6387e2e49794 100644
--- a/drivers/mfd/nct6694.c
+++ b/drivers/mfd/nct6694.c
@@ -49,7 +49,7 @@ static struct nct6694_usb_data *to_nct6694_usb_data(struct nct6694 *ddata)
 	return container_of(ddata, struct nct6694_usb_data, core);
 }
 
-static const struct mfd_cell nct6694_devs[] = {
+static const struct mfd_cell nct6694_usb_devs[] = {
 	MFD_CELL_NAME("nct6694-gpio"),
 	MFD_CELL_NAME("nct6694-gpio"),
 	MFD_CELL_NAME("nct6694-gpio"),
@@ -85,7 +85,7 @@ static const struct mfd_cell nct6694_devs[] = {
 	MFD_CELL_NAME("nct6694-rtc"),
 };
 
-static int nct6694_response_err_handling(struct nct6694 *ddata, unsigned char err_status)
+static int nct6694_usb_err_handling(struct nct6694 *ddata, unsigned char err_status)
 {
 	switch (err_status) {
 	case NCT6694_NO_ERROR:
@@ -110,7 +110,7 @@ static int nct6694_response_err_handling(struct nct6694 *ddata, unsigned char er
 }
 
 /**
- * nct6694_read_msg() - Read message from NCT6694 device
+ * nct6694_usb_read_msg() - Read message from NCT6694 device
  * @ddata: NCT6694 device pointer
  * @cmd_hd: command header structure
  * @buf: buffer to store the response data
@@ -121,7 +121,9 @@ static int nct6694_response_err_handling(struct nct6694 *ddata, unsigned char er
  *
  * Return: Negative value on error or 0 on success.
  */
-int nct6694_read_msg(struct nct6694 *ddata, const struct nct6694_cmd_header *cmd_hd, void *buf)
+int nct6694_usb_read_msg(struct nct6694 *ddata,
+			 const struct nct6694_cmd_header *cmd_hd,
+			 void *buf)
 {
 	struct nct6694_usb_data *usb_data = to_nct6694_usb_data(ddata);
 	union nct6694_usb_hdr *hdr = usb_data->hdr_buf;
@@ -169,12 +171,12 @@ int nct6694_read_msg(struct nct6694 *ddata, const struct nct6694_cmd_header *cmd
 
 	memcpy(buf, usb_data->data_buf, data_len);
 
-	return nct6694_response_err_handling(ddata, hdr->response_header.sts);
+	return nct6694_usb_err_handling(ddata, hdr->response_header.sts);
 }
-EXPORT_SYMBOL_GPL(nct6694_read_msg);
+EXPORT_SYMBOL_GPL(nct6694_usb_read_msg);
 
 /**
- * nct6694_write_msg() - Write message to NCT6694 device
+ * nct6694_usb_write_msg() - Write message to NCT6694 device
  * @ddata: NCT6694 device pointer
  * @cmd_hd: command header structure
  * @buf: buffer containing the data to be sent
@@ -184,7 +186,9 @@ EXPORT_SYMBOL_GPL(nct6694_read_msg);
  *
  * Return: Negative value on error or 0 on success.
  */
-int nct6694_write_msg(struct nct6694 *ddata, const struct nct6694_cmd_header *cmd_hd, void *buf)
+int nct6694_usb_write_msg(struct nct6694 *ddata,
+			  const struct nct6694_cmd_header *cmd_hd,
+			  void *buf)
 {
 	struct nct6694_usb_data *usb_data = to_nct6694_usb_data(ddata);
 	union nct6694_usb_hdr *hdr = usb_data->hdr_buf;
@@ -239,11 +243,11 @@ int nct6694_write_msg(struct nct6694 *ddata, const struct nct6694_cmd_header *cm
 
 	memcpy(buf, usb_data->data_buf, data_len);
 
-	return nct6694_response_err_handling(ddata, hdr->response_header.sts);
+	return nct6694_usb_err_handling(ddata, hdr->response_header.sts);
 }
-EXPORT_SYMBOL_GPL(nct6694_write_msg);
+EXPORT_SYMBOL_GPL(nct6694_usb_write_msg);
 
-static void usb_int_callback(struct urb *urb)
+static void nct6694_usb_int_callback(struct urb *urb)
 {
 	struct nct6694 *ddata = urb->context;
 	__le32 *status_le = urb->transfer_buffer;
@@ -364,7 +368,7 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 	int_pipe = usb_rcvintpipe(usb_dev, NCT6694_INT_IN_EP);
 	usb_fill_int_urb(usb_data->int_urb, usb_dev, int_pipe,
 			 usb_data->int_buf, sizeof(*usb_data->int_buf),
-			 usb_int_callback, ddata,
+			 nct6694_usb_int_callback, ddata,
 			 usb_pipe_endpoint(usb_dev, int_pipe)->desc.bInterval);
 
 	ret = usb_submit_urb(usb_data->int_urb, GFP_KERNEL);
@@ -373,7 +377,7 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 
 	usb_set_intfdata(iface, ddata);
 
-	ret = mfd_add_hotplug_devices(dev, nct6694_devs, ARRAY_SIZE(nct6694_devs));
+	ret = mfd_add_hotplug_devices(dev, nct6694_usb_devs, ARRAY_SIZE(nct6694_usb_devs));
 	if (ret)
 		goto err_mfd;
 
@@ -407,20 +411,20 @@ static void nct6694_usb_disconnect(struct usb_interface *iface)
 	usb_free_urb(usb_data->int_urb);
 }
 
-static const struct usb_device_id nct6694_ids[] = {
+static const struct usb_device_id nct6694_usb_ids[] = {
 	{ USB_DEVICE_AND_INTERFACE_INFO(NCT6694_VENDOR_ID, NCT6694_PRODUCT_ID, 0xFF, 0x00, 0x00) },
 	{ }
 };
-MODULE_DEVICE_TABLE(usb, nct6694_ids);
+MODULE_DEVICE_TABLE(usb, nct6694_usb_ids);
 
 static struct usb_driver nct6694_usb_driver = {
-	.name		= "nct6694",
-	.id_table	= nct6694_ids,
+	.name		= "nct6694-usb",
+	.id_table	= nct6694_usb_ids,
 	.probe		= nct6694_usb_probe,
 	.disconnect	= nct6694_usb_disconnect,
 };
 module_usb_driver(nct6694_usb_driver);
 
-MODULE_DESCRIPTION("Nuvoton NCT6694 core driver");
+MODULE_DESCRIPTION("Nuvoton NCT6694 USB transport driver");
 MODULE_AUTHOR("Ming Yu <tmyu0@nuvoton.com>");
 MODULE_LICENSE("GPL");
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index b0c42341185a..24cfe6a03ef0 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -89,7 +89,25 @@ struct nct6694 {
 	struct irq_domain *domain;
 };
 
-int nct6694_read_msg(struct nct6694 *ddata, const struct nct6694_cmd_header *cmd_hd, void *buf);
-int nct6694_write_msg(struct nct6694 *ddata, const struct nct6694_cmd_header *cmd_hd, void *buf);
+int nct6694_usb_read_msg(struct nct6694 *ddata,
+			 const struct nct6694_cmd_header *cmd_hd,
+			 void *buf);
+int nct6694_usb_write_msg(struct nct6694 *ddata,
+			  const struct nct6694_cmd_header *cmd_hd,
+			  void *buf);
+
+static inline int nct6694_read_msg(struct nct6694 *ddata,
+				   const struct nct6694_cmd_header *cmd_hd,
+				   void *buf)
+{
+	return nct6694_usb_read_msg(ddata, cmd_hd, buf);
+}
+
+static inline int nct6694_write_msg(struct nct6694 *ddata,
+				    const struct nct6694_cmd_header *cmd_hd,
+				    void *buf)
+{
+	return nct6694_usb_write_msg(ddata, cmd_hd, buf);
+}
 
 #endif
-- 
2.34.1

