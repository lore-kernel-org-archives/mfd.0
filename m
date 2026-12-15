Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366456;
	b=1zwjvS8XRR3G8jyKd1qf6qLC+94MDKzl+NZmKp/pA+QFurxw8zxS+i5GvgZHYPxTbM02
	 DKKIQmYMbZPmhW3bDq+8vdZy+EIGDatV77s1tNhyyKzSVkfYL1E0Xteft8ltEdsQj5Y3W
	 /stZGSipFvTwaMy/WJ73454YTZ1xrC9Q4ocB88LWQ9GHqN3rpQ1gJglyhOpJg0YgzX/9L
	 0+WPmImipKRPz1pV6ybCrPeFNfrXuiNKLosrM1CY+UksytWxkIFnI+YoXkIGiw3M6MRs6
	 iVbMmeVKKhx5CiogQF16adWDVDzjDPZKdqEaS81heNW/Shit6gMd4QoaKqappLx664Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
	b=ix57Dy22lqZj6Sk3Xku1Hwyf3mbp4TDMZ+GcN25fzOudtW+R59fdQujElZJwYW4aBQGo
	 ZiV/0SB07zaFGL0Db6jA2FMU65lY9Zy3VU2oEtEG6DX973aPRa2sE4R0DoIUfNBaqWbzB
	 4yU0H9+VcLjF/5XLBaozG4m0fRmglqFONcdyI4qFdYjyzurtZYXUERCR2oqx+K6SwILSH
	 ZFNS8QXuk2Vr81XkLimeLLXaINcSbc4HWIcIUJfGRHZi2/ilHZqmyIuzd1mremkvtstvB
	 sEHtEvdcSVMSMQmLAIevom9rIHkGq6XzSi7PzIS9GRptxy5pWb4fbIvib9TN3dODm6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbNI3GQw;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79D2606A327
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 20:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbNI3GQw
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a4e434818so550325eec.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 12:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366455; x=1797971255; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=VbNI3GQweJU+odeqS4Jl+lRQwgOAJVkSBJu5CfdEpZaAK6h2DCkgqZdamvJmXfFALJ
         4BpZKIqzWwH2F/guSzAUtxAw4kTpNAhJqHKhqr/loXUkPo7h5Q/yEzEr/6/1RmSu6+oq
         HmwzSJvhRBm0NZI+WB+Lc2eAUo7oeX5Coq4puJCv2Lfh7dRAOYOorb+xA8rSh/JJlwea
         92sPaTvG6+zU3M5NX5QH0NW2souqqQr1CWCECKP5evGgScSTewn3f8IjuZuOk32plcjd
         I7uIMul1aCoYi/H50bTlrTpI+CDyIFtAbr864p6AiXSJ7bDSFRi1Pd9wTSQwtQpf1Uu1
         TpOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366455; x=1797971255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=2Kk2ZycgpsYwXujcQ3LodSv6vUsmg84opKWvrh5dfOGmo4LtUED1jCn/36Fdoz6jvT
         vVn5bUhJMZhc/gjUoBWQbb4MXVs7NyB01T7z5mhgD8T6dJr6ROmOEfDmCU7jQtIrwlw6
         rd2094PkNFPjTgZDsvNdVKqzwT+qffJWSGz3KoroL39mZYCn41Ve/FemKdFtD3fJFxh0
         MXPDvgxs+dCn1OLCKGRyxwNM93J94Y24aXKvUA/fNePoO+HKcke5ZymgX63DoIg29Y58
         cWkZdtWi5mmb9gXcaawKdPaRjzxsAv7XC+Pzreza74QjcGzzIbEoP0XaaaJNJ4Lk2kB0
         UEcw==
X-Forwarded-Encrypted: i=1; AL+hErFZW1JkGdiO9rZQ1w8azDl0Rofn1N5gizJN9sgoBfklgVrzWxreott24yf4pqJQI/IDbjM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEdGznGgFoVyH0R4fDFtqLgGSSQMCxTFrOSzZsblu89VbsUr6aj
	0a5CCaPocRkdPzB1nRclwaVZEykHfZZeOHwSrg7Cc5GGIWKIKxo6RaYD
X-Gm-Gg: AZFdTZch/OvO+J0Xnx9l213Qjj0NTaNRHYWVZpe0Q1HHwxvfiOSKFq3hVBz3an2EjQm
	TMZwrrO3k1xujoQUDEZfMNR3EHPoXIjIlH3HN81GQCuZRkFU/PXYAd6/7fs5R6h4LNcExsqK3rD
	+65FJ1wRUQ3/Ub0cLl5xjHr+PKRwDl1f9Yatvyn2UfxI3ISo0hlkjVbqgXZDtD54EPITpol0mnG
	WvRYCu675DV84Bcw5po918u5NkQC4NAieU0/KeDACu7Df8rcr3bGiLQXqNf7RQ0wF6uaDaVgd9U
	10EIQ4m8uCqZf9fpfbhWQcu2njacmxyVhSj7zrlva1UpK6MuOgmlB69EJNZcSR59RZlGg2VLP09
	/qu0WOc36evgLVQSmoHIBXPnsqlCEG5EJZvioNg8YUPD+MI0DZugCsTSoB8cXGqyv3i/PvJyCJi
	N2ZC/XY//ycXWfMWN9L+pMGBgLXnq90Dc7XcGU7DU21F0uwj3rlGGiRvUDH64lJdPYsrAYMzSmw
	E/gegHKCBg8chvjwjZVDvrlJfBD6cTdw8x5PTMvt3VcoYx7BInJMwi/WaWaJTlMn7Fz7lrIOHMl
	J/jm0T7FcqIcuW0l62TZxBqsfZe/1u5q7VkQb1c4Q7HBjrm/E7yCwwXsIw==
X-Received: by 2002:a05:7300:220f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a53f8d351mr891430eec.4.1797366454661;
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
Received: from cachybull ([2806:267:6409:13ca:7981:528e:5d0d:27ba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm7395183eec.13.2026.12.15.12.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] mfd: core: Remove software node after unregistering platform device
Date: Tue, 15 Dec 2026 12:27:13 -0800
Message-ID: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>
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
so the secondary software node link stays intact until the child
driver and any sub-devices have been torn down, while still detaching
cell->swnode synchronously before mfd_remove_devices() returns rather
than deferring to platform_device_release().

With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
acpi_unbind_one() moves the secondary node attached by this device
onto dev->fwnode and clears the shared fn->secondary, so the
subsequent device_remove_software_node() drops the reference taken in
mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
so device_remove_software_node() clears the secondary node directly.

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Note on dependency and merge path:
This change strictly depends on "driver core: swnode: only release
owned secondary software nodes" from Dmitry Torokhov's series [1];
without it, reordering leaves a shared ACPI primary node with a
dangling fn->secondary (use-after-free on rebind). Danilo offered to
take this patch through the driver-core tree on top of Dmitry's series
if Lee is fine with providing an Acked-by [2].

Changes in v3:
- Moved the dependency note out of the commit message to below '---'
  as requested by Andy and Lee.
- Collected Reviewed-by tags from Andy Shevchenko and Bartosz
  Golaszewski.

Changes in v2:
- Rebased on top of Dmitry Torokhov's series "driver core: swnode: fix
  release with shared primary fwnode" [1], which tracks secondary
  software node ownership via DEV_FLAG_SWNODE_ADDED and handles
  detaching shared primary fwnodes automatically in set_primary_fwnode().
- Dropped the shared_fwnode / set_secondary_fwnode(dev->parent, NULL)
  workaround from v1, which leaked cell->swnode on non-ACPI shared
  primary fwnodes.
- Documented why the reorder is safe with DEV_FLAG_SWNODE_ADDED in the
  commit message and added an inline comment in mfd_remove_devices_fn().
- Tested on Lenovo IdeaPad Slim 5 16IRL8 (Intel LPSS / i2c-designware,
  ELAN06FA:00 touchpad: 10 intel-lpss + 3 i2c_designware unbind/bind
  cycles) and KUnit (platform-device-swnode, property-entry,
  software-node-links).

v2: https://lore.kernel.org/r/20261206005755.27703-1-cesarcibrian.ai@gmail.com
v1: https://lore.kernel.org/r/20261204181605.22364-1-cesarcibrian.ai@gmail.com
[1] https://lore.kernel.org/r/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com
[2] https://lore.kernel.org/r/DND6CYGDKSSC.1ZXTPX17DK3GF@kernel.org

 drivers/mfd/mfd-core.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26..c425efce7 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -368,9 +368,6 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	if (level && cell->level > *level)
 		return 0;
 
-	if (cell->swnode)
-		device_remove_software_node(&pdev->dev);
-
 	scoped_guard(mutex, &mfd_of_node_mutex) {
 		list_for_each_entry_safe(of_entry, tmp, &mfd_of_node_list, list)
 			if (of_entry->dev == &pdev->dev) {
@@ -383,6 +380,14 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 					       cell->num_parent_supplies);
 
 	platform_device_unregister(pdev);
+
+	/*
+	 * Sub-devices may share our fwnode; drop the software node only after
+	 * they are gone (device_for_each_child_reverse() holds a ref on dev).
+	 */
+	if (cell->swnode)
+		device_remove_software_node(&pdev->dev);
+
 	return 0;
 }
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
prerequisite-patch-id: ed0efd312ca226c19c3c6916586712f824a1b169
prerequisite-patch-id: 81bc64d09d9fff08f990ad2644078b100f3ee30d
prerequisite-patch-id: 411121a99a0e343557184b4b20615ca0b5ceab02
-- 
2.56.1

