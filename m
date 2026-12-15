Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363865;
	b=Ernp6TlO5LQJYXCfD0zU4WHEUkw7CYilUOe8p67y6IocrcS97LmQYBuDNeFxtZrLEfW9
	 UpSyWTvLhvfVCLwtS8dcicZsYIJ0mNW0Bzi0xgGrkpj3Zw4vtIwdqraIpc1BLKURc0eUN
	 9+CG6ug5Jy8VELZsE17qL8o3h3+eSlRqvsI9XSxjCUvKWNbusr06VyJzUwnDM/kf1ktBD
	 cw8pp3KjA4owlALLBj5IVWzR0aGMVzORRl1RbCvO2U58vCAbiWaFMGDT3V9OJq2eouuDB
	 FDAqFwj/vylZSgGj1PtZkDlr7MoWETf5UxWFLdARWmSag8TjAmABuoG68Uu+NSZJR0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
	b=LixkeAftNHTNwQcxCPXZxjDeHDyKiOCuqbB5ZNxTHz/M+PnggNwHWuCr9fvV/ZLOz+yw
	 Acvyh1+BgfMU+Sgms01oroVzMKbpzF/yAHrNoNLD/EZXQY9ZCj0PRB0wWbHaVQMn/fIR9
	 pKunld1mfJUGgku2IoU11esGcI8tfUHUiu5WJ/mDlDEpv3uGZ+Z2CPAScD3KBcKMhXSPa
	 TagnIBBZJHIWvOy+m7rJT3ACh24DiciOaiqOWbdC44Rka+yK9sHbjJY0qsE0YNYSOhEYV
	 /iZrTH1uEdz7mg67Qxjq7EMjTWe73WKbUaVdYx6eAcep1nbhiJzPN97ov54hN6oY5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=BjuXYmrL;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18CA606A68D
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 19:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18CA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=BjuXYmrL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so11247415e9.3
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 11:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363863; x=1797968663; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=BjuXYmrL3M+5erQ6SlixzIZ4cmYypZiYN/+ic8+GLPQPNK3TWtMeQQB1du7v849cl3
         WtmTqgA8g44Q1UUL8X7uhmuVmsCZeFCUOpLAiruOI/hKg7Xfej3IvnjKs2fuUgM/vd5D
         b9mvPmPvZUKdHQ6ReWUxe/nqTSLOWAbQ3ZnAc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363863; x=1797968663;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=q09hiFdUTg6RO+Sy6Xg1MfNn7phvHTtHKfuYXnSNdY9pteMTWa60z4fbZt4e/CA4OV
         wqe1ilSv/EgIIeMFgptikU+u589y8R+l/dTFwI0d6Fnf5fKC7h82KUMsDV2v8w6fZ9dM
         OMozhnMqA+Xin4uLw8VqC3GI/pw/8Guussk/MWvIQg7nGx0SRp6b/1oVHvsFQPiJGIdB
         TNwi21lbhqDZUXjs3lM1YLF6Be1MgT+uElzkkdOkt/EsEkqVaSUvElCD888DPSn2oBFc
         t9FGhHZ6fsXTpNuhXbW+9FJDvtMdUMHwVsnLP+0kILhZtQGdF3OLd991mJNPQ+9/7Wsc
         DpfQ==
X-Forwarded-Encrypted: i=1; AL+hErFvuKS4GcBUndyW9yTRqzsqjYCPNo9hk3vLZXYg8kKPR9aIk9r5DBPObXTX/7JLX7VVkIO4tEM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFpxrJ9g2IEzRVzlscvY2aGfIsUWvbQZ1Ey1Oyh1hJCo7D7J4MB
	IvxzwBGwLcQ9YrxYNpkqB64v/5Fxb49lySK/4TtksKBT6sj2dPU3o4VGedXbY5yozhA=
X-Gm-Gg: AZFdTZcM6Xw5kOqlmpJ5qtbW/rxATTey0fkoIVqI42Fm17dVQdojoskqpSIwcMnY7Gw
	00hxc0u4w0NBe1avUtLr79D6qFkHtES34EwWP+wbPVuoN4jWUUJYtNcMU1WdJyqxhZ+xiEbqR7d
	pi9e1rqjELze37fGuDScJoaXhsPDOA6XNblFiaCC/cMcgt48xG959ZiV8G/R8RqfwKaDd69s0ns
	6zH4Cjfmq0P2NgVQEud7aGHtwZncaQ5iZJ+FGzVAtq18i3Za44Lyh84kvhSeZJeIRA/kFCoDDUv
	UlJo/jrKwSSeSWPgjcNIMyDEtgw3Z9W7mRla+70FiSlJ/IvBIQ2Q6mtTJuZUOuEdYPu5W4xd4tX
	T0OdFz/rbM5J8KjWR7fftxY73AykuLVOkoF9f8j3lCLwhmqjVas8SXPOLWfn9udG+topWr3eem7
	DvE9Cvi6iII1OtysiK+xmMkDQA+JCNQI8WuahqAYzLa88cZ5TOwA8l/3iXRR3Gpb7A9uc0jY4xh
	6RZnD7QM6GPIT22HyQPtaHTKL7JD013zfPYkl6tafyffoglbpCkl7pyg1FrWk3pJbL6OrCgYoD5
	vpCwE2R32pEnsur8YiHflzu5aN+/qHjjK/26Z/7dTAk57y0hwnu18oJeuEDpozy6YFoZBmvEsvq
	e0FeOjVjZ3o9tX9KSxRyyqme1kcxmhwYmj03FZ/VeSu9ogaeA+xGRE2fIHW7fZqCPV/FxMlRJea
	czXNbN1RtalYWn943xXdBi7MYbBI5UPoBvhVv/m3UwzJmIrf/1ByHMJ+AomfOIakX8bYQn9it02
	2G3/EHa8CSktPsn36O2Xguwz+8dnsBVEyf9ZjQ1pNxqv9liL+PEBClZIdZE0lGFfA==
X-Received: by 2002:a05:600c:3e8d:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd936aa2e3mr458665e9.9.1797363862679;
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm514640f8f.21.2026.12.15.11.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:19 +0000
Message-ID: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 1/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since commit 0d97bae9abbe ("netconsole: register one console per
target") the console of a target is called netcons_<target name>. Only
15 characters of that fit in the name of a console and a target made
through configfs always has index 0, so targets whose names start with
the same seven characters get consoles with the same name and index.
For example, with targets called target_alpha and target_beta:

    # grep netcons /proc/consoles
    netcons_target_0     -W- (E  N   )
    netcons_target_0     -W- (E  N   )

This becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied, enabling
target_beta prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target gets no directory there, so its loglevel can't be set.

The name of a console can only ever hold part of the target name, so
let's leave the target name out of it. Every console is now called
netcons_, and its index comes from an IDA which all targets share. The
targets above become netcons_0 and netcons_1 and, with that series
applied, get a directory each in /sys/class/console. The targets from
netconsole= are created first, so cmdline<N> still has index N.

The index is allocated when the target is created, so the console keeps
its name if the target is disabled and enabled again.

A target's console can no longer be guessed from the target's name, so
the next patch shows it in configfs.

The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..54b70ff256c6 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -44,6 +44,7 @@
 #include <linux/configfs.h>
 #include <linux/etherdevice.h>
 #include <linux/hex.h>
+#include <linux/idr.h>
 #include <linux/u64_stats_sync.h>
 #include <linux/utsname.h>
 #include <linux/rtnetlink.h>
@@ -124,6 +125,8 @@ static DEFINE_MUTEX(target_cleanup_list_lock);
 
 static struct workqueue_struct *netconsole_wq;
 
+static DEFINE_IDA(console_index_ida);
+
 struct netconsole_target_stats  {
 	u64_stats_t xmit_drop_count;
 	u64_stats_t enomem_count;
@@ -731,10 +734,19 @@ out_unlock:
 static struct netconsole_target *alloc_and_init(void)
 {
 	struct netconsole_target *nt;
+	int index;
 
 	nt = kzalloc_obj(*nt);
 	if (!nt)
-		return nt;
+		return ERR_PTR(-ENOMEM);
+
+	index = ida_alloc_max(&console_index_ida, SHRT_MAX, GFP_KERNEL);
+	if (index < 0) {
+		kfree(nt);
+		return ERR_PTR(index);
+	}
+	strscpy(nt->console.name, "netcons_");
+	nt->console.index = index;
 
 	if (IS_ENABLED(CONFIG_NETCONSOLE_EXTENDED_LOG))
 		nt->extended = true;
@@ -1811,6 +1823,7 @@ static void netconsole_target_release(struct config_item *item)
 	struct netconsole_target *nt = to_target(item);
 
 	kfree(rcu_access_pointer(nt->userdata));
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
@@ -1874,14 +1887,11 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	}
 
 	nt = alloc_and_init();
-	if (!nt)
-		return ERR_PTR(-ENOMEM);
+	if (IS_ERR(nt))
+		return ERR_CAST(nt);
 
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
-	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
-		 name);
 
 	/* Adding, but it is disabled */
 	spin_lock_irqsave(&target_list_lock, flags);
@@ -2729,10 +2739,8 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 	int err;
 
 	nt = alloc_and_init();
-	if (!nt) {
-		err = -ENOMEM;
-		goto fail;
-	}
+	if (IS_ERR(nt))
+		return nt;
 
 	if (*target_config == '+') {
 		nt->extended = true;
@@ -2772,14 +2780,12 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 			 */
 			goto fail;
 	}
-	/* netcons_cmdline<N> does not fit, printk shows the index after it */
-	strscpy(nt->console.name, "netcons_" NETCONSOLE_PARAM_TARGET_PREFIX);
-	nt->console.index = cmdline_count;
 	populate_configfs_item(nt, cmdline_count);
 
 	return nt;
 
 fail:
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 	return ERR_PTR(err);
 }
@@ -2795,6 +2801,7 @@ static void free_param_target(struct netconsole_target *nt)
 #ifdef	CONFIG_NETCONSOLE_DYNAMIC
 	kfree(rcu_access_pointer(nt->userdata));
 #endif
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
-- 
2.56.1

