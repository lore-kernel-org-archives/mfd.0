Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408183;
	b=XmMSrTp+A8jISimXJ1HflC4FoUhiUt17VELayGoMXHzN/Z4SCQKgMfpa54NoSiglQ3zx
	 atOz77EJ/MnxkNITdabjmcEy8NkgQrAHAiuEWEUAfNzLzn8yZtMpvw+8wQ14L+3RrkbYJ
	 BGoo6tq1oNchkP6tgswpJRRhcg2tswSTTLQwMEzAV86up5+SFpHCpDT/5NUVc0o1HfW//
	 UYllIPYZ/oQquuTJrFxIKLHC2WDccmjCotgjehWmGT5kzWfWFLCiNJOxJHlwSiLTWLfsB
	 t1+KytlmgkcA3bO2ZeBCxW4Mp8byPQxQZll7OVbLyRgwz+voVROS6O4uF0YPGC0JcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/tqXNfbS8+MXVLUjbif4CANmeQQWtq7A93+0nMdVJ4E=;
	b=Pa7JQpe88aq3HDYu3NKl4rCg18wPsowTJZLTnaKs1dAC1vItusZ5x7TfrMkLCGHKpPKW
	 eIo77rF+swiChRFOy++r/nY9k81asEGfAdO4Z4DcLhdQWdGqlnDzyE2wafELTSCcrG4mw
	 JeiviOPokKJ2JN08+N3xAeWo6OCMJU174J8yTkg/gSIfDX1wqvNkN0awo4zv9VKEDTZND
	 ld5eRZM1R/eYkv9plFkKYdyJGCJZDzsX9GLVrukqVByoObo6u1lS3r7VpqB7Fye/o3eUe
	 5WoUT8jjFfJqEeZWWI1mdrTMSsnL9ww3BSweINVQfSV/XoOa6WvAAgP9Qyo1PdNjFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+qlES5D;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DC5606A681
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 18:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DC5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+qlES5D
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-170135e43c7so2512404c88.0
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 10:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408182; x=1797012982; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tqXNfbS8+MXVLUjbif4CANmeQQWtq7A93+0nMdVJ4E=;
        b=Q+qlES5DY3dgrsKA/1p/nd7SLSHLjecwIKbarKctxvMLUlVOncxcV86NwNd2muCH8X
         GVgg0apNYEk+Zrh8xzUKQoUYGg4FPdOiusdvWVHcKUnq7aHIyUcc76nUm/oCvrQJ/RD5
         cer7w0YZWRL6HIz4bhYQ0NtjM37NPqIpwponqF155fU2hQ6FlCMWc6gmdv+aie/O8z7F
         P40PNFw6W0tiSPYKOdWbmpI3KePl3GZ6WsCUxeSd67JWtEXEZ0n9TApmHUURfS05xHCS
         OlAFz+n+DQ32pEkGSI1gi2dyMtRUibH8/Hwb8HcxJmNie/BmuFBQvzmVtdPLkhqJUKIn
         kO4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408182; x=1797012982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tqXNfbS8+MXVLUjbif4CANmeQQWtq7A93+0nMdVJ4E=;
        b=jCjS2NgS9ZJVs7CR6WK6sVQQruYpTgmv4BXwRtH6VY/MMLFxVidluciISiYk5KIKmE
         n/sPcdDmIHH6fSPQ+XdhYwpADUBhWwU7q7K5auP+emj4lovcRMXhZDFiV/f0CHU0UmdG
         Btjh/AR7LBaQ4k7uXZyQWOfl7DyMWGsfcXLHP8Ntuf1q+eNZv36HIhCOh4uBPKXiZiyM
         6DQ9LtK32/pYOsPa6Bebaa7gl1e4YAd4gw6+KS7+9oxwFOkot4N3Qj0/vHQKksouE+os
         ElvPIxKzhYdCCYlTXolP5MD5sWZ07dzl1MN9iAYL3O1omvxGa7J/OCCR/7XToA50/47Y
         5kSA==
X-Gm-Message-State: AB4q+uFSboUdZMu75olEPZJ2ILKBe1j1DNY1283C/ys809C3EFUNm7S4
	HDbD7E0RdDKxQcPyQxVBzSauVIrUtVNzfTII/cNwoTyzMVJ/GpfLvlS6
X-Gm-Gg: AZFdTZfxWYZul5LPCcUROGtMscXwLV//hxCAj7fQKTKoRzuqJJvdHAQDlpHY2VRrLy1
	OUstM6Y/VD2xzUxg9iHnFcPPyhR+k3zJxsxG4JjhjlhoksEkGU6zwhLQx791uHeK2KaAm06Low8
	lfkOkRfTD0xcVqNzjgBTMS4X2JTlUZXi6CWF5OAaddwgBPn4FPb+BfcpHVbeLf2Ird/BktATEzt
	GAYK4PS9fjAHI4YaiUNK7AMoe6Nts+PQtNAbzyYHOByjbeJu+JjLoeOMVWrVSKwk+37Tz5cFOBw
	XNEppAhRP2OPtO6Z6hjkP0YKOaWD8mVuCtbCSa99KRTk2wEIM0rVhLaa4iszKxjS2SmPolvB4jU
	MoRw8B9WsC6inFHF9hzvhe0kWnhLPVFrW9y4r5+et7x2OHU5ga7H7NgofOpH+s13VPc2/hiPRHf
	1y8wuDgziBNEkU4EdN9PEgshd3JXr5DGs77UZZCwOFbLo6L3aK8Y7NLqgvdsv2rn4w29b0a3rKP
	mjtcAIhIXFFrvpdd+6yan7HD262ETbRupEgnmBymsViSxl49q28eYbzd2L/hVq66peUOVsgYk4+
	oSuQ52YkPpgxhWb1F8tX
X-Received: by 2002:a05:693c:65ca:b0:36c:b138:651e with SMTP id 5a478bee46e88-3875212d2a9mr2559864eec.22.1796408182021;
        Fri, 04 Dec 2026 10:16:22 -0800 (PST)
Received: from cachybull ([2a09:bac5:49fa:2da5::48c:65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm10150311eec.5.2026.12.04.10.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:16:21 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: mfd@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cesar Cibrian <cesarcibrian.ai@gmail.com>
Subject: [PATCH] mfd: core: Remove software node after unregistering platform device
Date: Fri,  4 Dec 2026 10:16:05 -0800
Message-ID: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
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

mfd_add_device() attaches cell->swnode before calling
platform_device_add(), but mfd_remove_devices_fn() calls
device_remove_software_node() before platform_device_unregister().

If the child driver propagates dev_fwnode() to a sub-device (for
example, i2c-designware sharing its fwnode with the i2c_adapter
device on Intel LPSS), removing the software node first clears
fwnode->secondary while the sub-device is still registered. When
platform_device_unregister() subsequently tears down the child,
software_node_notify_remove() sees dev_to_swnode() == NULL on the
sub-device and skips cleanup, leaking a swnode reference and
leaving a stale sysfs symlink that triggers a warning on rebind:

sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'

Move device_remove_software_node() after platform_device_unregister()
(device_for_each_child_reverse() holds a reference on dev throughout
mfd_remove_devices_fn()). Because acpi_unbind_one() calls
set_primary_fwnode(dev, NULL), which skips clearing fn->secondary
when fn == dev->parent->fwnode, also clear the parent's secondary
fwnode when the child shared its parent's fwnode so rebinding does
not fail with -EBUSY.

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
---
 drivers/mfd/mfd-core.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26..aa479c2ea 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -358,6 +358,7 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	const struct mfd_cell *cell;
 	struct mfd_of_node_entry *of_entry, *tmp;
 	int *level = data;
+	bool shared_fwnode;
 
 	if (dev->type != &mfd_dev_type)
 		return 0;
@@ -368,9 +369,6 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	if (level && cell->level > *level)
 		return 0;
 
-	if (cell->swnode)
-		device_remove_software_node(&pdev->dev);
-
 	scoped_guard(mutex, &mfd_of_node_mutex) {
 		list_for_each_entry_safe(of_entry, tmp, &mfd_of_node_list, list)
 			if (of_entry->dev == &pdev->dev) {
@@ -382,7 +380,17 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	regulator_bulk_unregister_supply_alias(dev, cell->parent_supplies,
 					       cell->num_parent_supplies);
 
+	shared_fwnode = dev->parent && dev_fwnode(dev) &&
+			dev_fwnode(dev) == dev_fwnode(dev->parent);
+
 	platform_device_unregister(pdev);
+
+	if (cell->swnode) {
+		if (shared_fwnode)
+			set_secondary_fwnode(dev->parent, NULL);
+		device_remove_software_node(&pdev->dev);
+	}
+
 	return 0;
 }
 
-- 
2.56.1

