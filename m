Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662354;
	b=FZ0A3PyFG2WqEDjsb+l/vokScjCMWf8Hljrqui7Z6MaaS9LL8BnDiQAfKOhyy9GcUDgK
	 gfX5KE7ig9DuWw/Mnte0oEmeROQTVcBnzWGsWYo3g1m6jnZsVpmRGiDYaLCIhXkeKKtRs
	 3vF3QVaZwLAZbsCLlD+PmJUSh0YSwVzTaBDN3XE/3Z4cI5NF0S8GvIdT4lnxKDL9UH2nJ
	 bsW93wkqcy76A0OFAP3u756PrNYjGxkSL5QNpx6tUcuHGkACKijSJCDCVpxP+L2uuP7zK
	 tEuxtcgSx4iHDkKdJgGEJ9vbiRHtn7OTq9bhFH40lbCwcDQHx49NdcD6VC0bmlCI1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662354;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=OEgtnTM67v2FG/sg3dH8rt4/s9EumA7O1bafGS+C00w=;
	b=hnFLoTPER9xILmabPcrwzaIl8FwskHOIr6uqCIctST584u3KFCw5WkdXLjDRiLW4/KVQ
	 ahpGXk2en5lsV1QT08l/9vlXF4keelrAKFLn8OHLv62IQkenhm0P5rYCJ9d42YjEkJhLW
	 pPqaBCN71kyWLeBwtcFqIS6yz4rataG91IfZtTPqFOH1o8vheyMK7/AkfI4iKpyWzRBSk
	 ZiFQWOCvKwovQBPrRGZSVHI6Wnp7PsQsXUfzR9Bk76vIftRzUfsqm+lHBJmVs/DXEvPb7
	 SZc2K7w6/I0HkIWBLg1Yn91tbKrFHgziVYO8YRIp6m4PmbVIKtg0NoapWbSiGuLno6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sP7ZYiCC;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5402860A2627
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5402860A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sP7ZYiCC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 02BC31A19C0;
	Mon,  7 Dec 2026 16:52:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CC54F60435;
	Mon,  7 Dec 2026 16:52:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 229B911EA15F1;
	Mon, 07 Dec 2026 17:52:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662352; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OEgtnTM67v2FG/sg3dH8rt4/s9EumA7O1bafGS+C00w=;
	b=sP7ZYiCCRQj1AFyMBP8Bb7aT06Oif0zNoI7J/fRh+5CZCL7vUNMjIFsCloHdyIpyc+bJnW
	nN3MvSHrhvgS26Q3KmSOd6zvSaOkljgRhKyevBf53g+fU4XAIpMju/6i6tLjWu4CVenKdd
	0Uq8Dyrq7jWyYyEsSSyLPvdTeI5xUZPl8WR0stNkhznTnn2HJltI0WdK8RSbfz3dV3RvFC
	egQNoXwprVNdXkZ3Z6zCfDzzHZfLaWgHf/EnX7vnHsJl0jUkLlSYZH4ASm3s+bViS6Uj+C
	FEujkMGddgsQLV/HtgwHuCTBuxIfsNWTcuj5uljpnFcqykKGWJQ2OhG0gRNPlg==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:52:05 +0100
Subject: [PATCH v9 08/11] mfd: cgbc: Add virtual I2C bus support
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-8-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Internally the Board Controller has a virtual I2C bus with some virtual
storage devices (EEPROM and RAM). So add a new I2C cell for this I2C
virtual bus.

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/mfd/cgbc-core.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index 1b45a1e41b03..ad2207aef697 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -65,6 +65,12 @@ static const struct cgbc_i2c_platform_data cgbc_i2c_ddc0_pdata = {
 	.cgbc_bus_id = 4,
 };
 
+static const struct cgbc_i2c_platform_data cgbc_i2c_i2cv_pdata = {
+	.name  = "cgbc-i2cv",
+	.cgbc_bus_id = 3,
+	.fixed_freq = true,
+};
+
 static const struct mfd_cell cgbc_devs[] = {
 	MFD_CELL_NAME("cgbc-backlight"),
 	MFD_CELL_NAME("cgbc-gpio"),
@@ -79,6 +85,11 @@ static const struct mfd_cell cgbc_devs[] = {
 		.platform_data = &cgbc_i2c_ddc0_pdata,
 		.pdata_size = sizeof(cgbc_i2c_ddc0_pdata),
 	},
+	{
+		.name = "cgbc-i2c",
+		.platform_data = &cgbc_i2c_i2cv_pdata,
+		.pdata_size = sizeof(cgbc_i2c_i2cv_pdata),
+	},
 	MFD_CELL_NAME("cgbc-wdt"),
 };
 

-- 
2.53.0

