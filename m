Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576621;
	b=3Rt05NCIWVGemjjvazXUVQYftC9lHJE+6XZW8u0Y8FxHLf2Og5qOzEdRsLcI6ROKD6+y
	 JVMOSh4F+3oKAJR+6cO6weJ8DPnr9vHey1QzOZtYjnurNNno72z/uTXa1PkBScHaJcX4r
	 vZR+ZN/qY4LgcJXOa0/pxuapokkLNuKoV/LdAbSZ7TUbUNBdD4X0d5YgeT9xkosPhdEZi
	 ZP+ukHIjMQ/Wm6fU88GjpUSKmbbCsXOK5mrxVrRCGmpnHh38eQf4QJIDuV0rJCLGvSwYl
	 N+id5SpEH+J6c8oS09fMlxImehX566Vm0q+gpzmRfghboExyyQgTftwxSwPsk86i5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576621;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/tDXCQkhte909Nn8wxrUXtk5SR7npAj9XXqD71+BJ1s=;
	b=mJFmW3CWOQyEZJf/vAQ/3qJkj2OUO4mt2We5ZY30J7SXft1q1uKcGfF6t3DLSax7Un3o
	 fRILuT8Ns5T2F+aRfNoxpEbMVjLxBCu7ICV9Rag7PWVMscUvuOL8tZipLScHDngWFRRaX
	 eabhcwXDCwoaaQHp/nIRuEl5cEyPftp/H2oX/yQHJvWL7odQH2p9DIg3KNGoceIoyv4BI
	 hTAz+0lj2HOiS45QvMQAJQIOFCIBoXRwkxJI93eVYtbQMYbD34jFgc4DVa3nxezzZyIm0
	 gzZZSJYzErjIp4jgppHKvm7gK4XX+CiirRMEv6+RWJ0ZzTmDy0BjDo7286wv5gFjuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=g+tKReTC;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEDE606A337
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 06:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEDE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=g+tKReTC
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 7C6D660000B5;
	Fri, 18 Dec 2026 07:50:13 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iI-NPRCQR003; Fri, 18 Dec 2026 07:50:12 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id B3DF760000B4;
	Fri, 18 Dec 2026 07:50:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com B3DF760000B4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576612;
	bh=/tDXCQkhte909Nn8wxrUXtk5SR7npAj9XXqD71+BJ1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=g+tKReTChylwbdTCB2I/7gQTxUzh/gdfFdfJooV3KO7rkgQVul+lCmArkTjy6TAQu
	 j54JLAwgrXXCftMX4YRWx4hc9ZyXwsz7gogqzgqJeKu4XYMomyA0jtXvZGO9BG5/3y
	 yziLmSvpaURB6za27Yn3q3I8a9yT2qmWFbL455Cxv7P9LkOU5VtNIMwLGiyRaeiPY5
	 D5PzMz4KrKHEJpfa2EbvIvnpSwPb6REr+hH6DMXTfBJU06nZespaovEuNPAz6T8V1j
	 VnI/HgH9trF6LiiN+iml10aK8sXq9klTrHrEo+14ybndkzMPaByEx3Wu9r+nrnyimQ
	 bSJEMpf1SlnMg==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C3FAB18000AE;
	Fri, 18 Dec 2026 14:50:11 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com,
	broonie@kernel.org,
	mfd@lists.linux.dev,
	lee@kernel.org,
	Frank.Li@nxp.com,
	lgirdwood@gmail.com
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v24 02/11] i3c: master: Fix firmware node reference ownership
Date: Fri, 18 Dec 2026 12:19:55 +0530
Message-Id: <20261218065004.3915317-3-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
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

A boardinfo entry stores the firmware node of the device it describes and
hands that node on to the device in i3c_master_register_new_i3c_devs().
Two reference counting bugs follow from that.

device_set_node() does not take a reference, but i3c_device_release()
drops one. The device therefore releases a reference it never acquired,
so the node is put once per device registration.

The reference the entry itself takes in i3c_master_add_i3c_boardinfo() is
never released. A boardinfo entry is allocated with devm on the
controller and lives as long as the controller does, so nothing ever
drops that reference.

Take a reference when handing the node to the device, and register a
devres action that releases the entry's own reference. Register the
action after the entry is allocated so that devres, which unwinds in
reverse, runs it before that memory is freed.

Move the reference acquisition and list insertion into
i3c_master_publish_i3c_boardinfo() so that every publisher of a boardinfo
entry gets the same reference handling.

Free the entry when publication fails, so that a failed publication
leaves nothing allocated and nothing on the list.

Fixes: ee170021bee1 ("i3c: master: Use unified device property interface")
Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/master.c | 61 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 58 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 38cabd832783..1be196661b92 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2243,8 +2243,13 @@ i3c_master_register_new_i3c_devs(struct i3c_master_controller *master)
 			dev_set_name(&desc->dev->dev, "%d-%02x", master->bus.id,
 				     desc->info.static_addr);
 
+		/*
+		 * device_set_node() does not take a reference while
+		 * i3c_device_release() drops one, so take it here.
+		 */
 		if (desc->boardinfo)
-			device_set_node(&desc->dev->dev, desc->boardinfo->fwnode);
+			device_set_node(&desc->dev->dev,
+					fwnode_handle_get(desc->boardinfo->fwnode));
 
 		/* If the device has IBI capability, set as wakeup capable */
 		if (master->ibi_wakeup && (desc->info.bcr & I3C_BCR_IBI_REQ_CAP))
@@ -3165,6 +3170,51 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
 	return 0;
 }
 
+static void i3c_master_put_boardinfo_fwnode(void *data)
+{
+	struct i3c_dev_boardinfo *boardinfo = data;
+
+	fwnode_handle_put(boardinfo->fwnode);
+}
+
+/**
+ * i3c_master_publish_i3c_boardinfo() - Make a boardinfo entry visible
+ * @master: Controller the entry describes a device of.
+ * @boardinfo: Entry allocated with devm on @master, already filled in.
+ * @fwnode: Firmware node @boardinfo describes.
+ *
+ * Take the firmware node reference the entry keeps, arrange for it to be
+ * released, and add the entry to @master's list. An entry needs its own
+ * reference because it may outlive the device it describes and hands the node
+ * on to it in i3c_master_register_new_i3c_devs(). The release action is
+ * registered after @boardinfo is allocated so that devres, which unwinds in
+ * reverse, runs it before that memory is freed.
+ *
+ * Context: The caller must hold @master's bus maintenance lock, or be in a
+ *	    bus registration path where no concurrent access is possible.
+ *
+ * Return: 0 on success, or a negative error code, in which case nothing has
+ *	   been published and the reference has already been dropped.
+ */
+static int i3c_master_publish_i3c_boardinfo(struct i3c_master_controller *master,
+					    struct i3c_dev_boardinfo *boardinfo,
+					    struct fwnode_handle *fwnode)
+{
+	struct device *dev = &master->dev;
+	int ret;
+
+	boardinfo->fwnode = fwnode_handle_get(fwnode);
+
+	ret = devm_add_action_or_reset(dev, i3c_master_put_boardinfo_fwnode,
+				       boardinfo);
+	if (ret)
+		return ret;
+
+	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
+
+	return 0;
+}
+
 static int
 i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 			     struct fwnode_handle *fwnode, u32 *reg)
@@ -3173,6 +3223,7 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	struct device *dev = &master->dev;
 	enum i3c_addr_slot_status addrstatus;
 	u32 init_dyn_addr = 0, static_addr_method = 0;
+	int ret;
 
 	boardinfo = devm_kzalloc_obj(dev, *boardinfo);
 	if (!boardinfo)
@@ -3234,8 +3285,12 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	}
 
 	boardinfo->init_dyn_addr = init_dyn_addr;
-	boardinfo->fwnode = fwnode_handle_get(fwnode);
-	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
+
+	ret = i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode);
+	if (ret) {
+		devm_kfree(dev, boardinfo);
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.25.1

