Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595461;
	b=mgZphzEgq7mRNvriezSI0EYVe3w9apbUmgT6hXtSYGQzahAuZLee1z2Fiyvrld7X+h37
	 ixIGy3+zSdkc6qZzgtunQJNaRkOcs60mHwjBOWT55uu0I4sm/3NcBvSx4MtSME5rZEeJL
	 tRiLuXXTqQ/fjeNeK07BBM2haFiAn99zKhG0gEKX9Gld6ZUi4XpOusaVgEE6lG48BZs1Q
	 b1Hzlk30XyqyOe4rQospd1h6Fv9Y31+64OW5awpxbf9AWVgxkC6RKZiEZI07T78lPsD6J
	 QTyXAWch7WQYTuBie6/qBi81KHsJI1E9vgCpl5fW9eKxIJiqmSj2wBC28EBiweWNSHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
	b=0pLGXvY5ocjzT/Jodg8SVVHYTxP7TEXm3kLPOxac/sV+II2iNZtuU1TtziWw1U3JCUxM
	 p/KAVIAet8I0UjKXvPoYeAe0/HAp7Y56HEtrng5qtYUFWYu2//mqK7KxSGvodeczaqlHH
	 d9I2JhjnXNgZuPJNflG0fJpr/aJmpJlpAtKiTeKjEVneKHDZCvhRyYXBsGIWJua68djLK
	 GCMZjeADKmJ9HdArJzVknv67v+mXt6kpc/d2qHZI1stEGo3eN7SkbkXFbyBT5Az1gUuth
	 k/8HwdLlxzDNw1ZdPxPmzYaG8Nz56e+0X6sEOmscRnFWOadqzWlhpLPRgxcs+ba0Axw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=m87unqsd;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A160E606A33C
	for <printk@lists.linux.dev>; Sun,  6 Dec 2026 22:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A160E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=m87unqsd
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b2fc584e77so6249797b3.1
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 14:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595460; x=1797200260; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=m87unqsdf/pFQfGVMF13jI84N0uxwPYrKaNwtaLKYn3rfkgGLoiA9YJ9+X9YfoEqhb
         n3EfNY/rjvKcYEWhsHpgTtIXIYMs+OAV4UL2keU0x1HSsd+Yx3TxVeFgoguhFIALzEZY
         4OY4liTR8qMwEVJrkUV5ZOmX2bIKt10pnwjLY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595460; x=1797200260;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=XLp++qzikQjNXJoFbpfwnDfKeeTZcky6QYXcWpuYWrot5+ZgbHdYhLpV+ln5o79HyV
         JqdiIrK/5GsPGMXPYJrgUuCLYKsqMKz3/GyMvc04BMbjHHg8TAayDONLw9SzcNw/JY5X
         zGwpQ4Hs7KCnXiH8/o+k7Tq/n52JNiIb0EEaI9YDCAufr0oX8X9i2vnPhAxDILUq1TiZ
         URjoZpsLCJwKOTU+99sX0tAgNur++Brz+UnKhGjH6clMXv5brIeAWsSE9opdiibq444L
         F2f43JxwlDEF7sO5nPxuYcPM2FKU9aqXGl4fqEfg0SiAiijF9XyzDCqCQ/ltvVcYCV7F
         PgUg==
X-Forwarded-Encrypted: i=1; AL+hErGNZ3FTUwpc4ZHwo7Gs5+Sx44U15wF2rawr78OQjaSlOoGfsHmXVSMKcVhT8RKMIuU7FoDanHE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGZRfcjuRWSK7I76lwhNoCDhCC1xnKmQfylkI55Aze3sS4Bi/to
	kX/Q2vRn5qgBn6pfya7cyiYgKmhxst3v9d3Tw/ldk45aeHDo/Zae4Ncyx2D7MqVcgOk=
X-Gm-Gg: AZFdTZdzGbRmTd9zXkcZxjHYAtx1uGytl5S8LyfTfiyNQfLeqVXoyEHddVHMiNIpewr
	4Emc1+yrPasMpsQ3PULjDmRQwFaz4O3E8RxNAhNTOSRIUxwYlQl3qEYG2yb65wX/QeGXsfCPaY+
	ABy17yrz5Effdqp+404m84QHLA8tgmRgyvEsMzOZTdSChlcK2SmG870QARecdtK1pwnyC4qkCYa
	M7TYuDZHXRu62NE7KTLiLpfKP8SURCrLAo9lGl+dDkrEU1xQC/jTt536t7TcxO8X/0wr8m0JAXI
	QZmOeYQve2ZnjONaYHJ3j+l/9S/VEbZt8TXC2yoWK1GksvYNe63HAeA+BxhRs5p3CXu5EKimLa4
	qISFtOyYZ59q8iiVtX39hOJIQp6Ks8KZGs+D4Cd32KLktsQhL0b9jP1P2niKvR69fkDDBn23Jyb
	qZC5Um0jBHMZafjSHvf3LNKeJedD2OJMdWcR/fSDlaru+g864gOJwldxV1ubWfBP2wsEZVdzuYQ
	VMBthpAwNXFIoVSKDF77JqpfDGX8/Ueqn5EY9u+JO/k8NcGQWkB+a7vIdhtzqVdIrSjmmvLtvmJ
	Xtr38H02uC0zjSUPjSyvudZRjKzpVhmlXnVevmKJJjV+weQPwLS86pfOyYaXfRe8laP/c+FlHAA
	MxRbmRLqtZzcwGqdbVMOuVsdBi48ZlkleVpBE3e07thzdHW3JX4FCFJGKsJ+hLuNT/oeeadtfdq
	bYU5XVfMAX9e2MaHgn6LoDN0IadkNGun9YVQEhbqZBdJNu8pzjbvRJFdfo1ayHLtYPvFFaTkwz/
	i4WBKLAQGsLNKUp390Gsoc=
X-Received: by 2002:a05:690c:b91:b0:8b4:fc2d:2fbc with SMTP id 00721157ae682-8b6606521b1mr27180107b3.17.1796595459785;
        Sun, 06 Dec 2026 14:17:39 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm37824647b3.25.2026.12.06.14.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:38 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:36 -0800
Message-ID: <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] netconsole: give the console of each target a unique
 name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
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

The targets which netcons_torture.sh creates all register as
netcons_netcons0 in the same way. A target called cmdline5 which was
not set up by netconsole= is cut to netcons_cmdline0 as well, and that
is already the console of the first target from the command line.

That commit said that names could collide, and on its own all this
means is that /proc/consoles can't tell these consoles apart. It
becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied on top,
enabling target_beta above prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target is left without a directory in /sys/class/console, so
there is no way to set its loglevel.

To fix this, let's give a new target the lowest index which no other
target with the same console name has. The targets above become
netcons_target_0 and netcons_target_1. A console name shorter than 15
characters, like netcons_foo, can only belong to one target, so target
foo keeps index 0 and is still netcons_foo0.

The index is chosen when the target is created, and not when its
console is registered, so that the console keeps its name while the
target is disabled and enabled again. Choosing it means looking at
every other target. A target is on target_list or
target_cleanup_list, except while process_resume_target() has taken it
off both, which it does with dynamic_netconsole_mutex held.
make_netconsole_target() thus takes that mutex and
target_cleanup_list_lock as well as target_list_lock.

Numbering all the consoles from one counter would be simpler, but then
target foo is no longer always netcons_foo0, and target a with index
10 would show up under the same name as target a1 with index 0.

I ran into this while testing the per-console loglevel series on top
of net-next, with the two targets above. With this patch they get
different names in /proc/consoles and, with that series applied, a
directory each in /sys/class/console. With 32768 targets sharing a
console name, mkdir of one more fails with ENOSPC until one of them is
removed. The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 65 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..348ae1b7decf 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -25,6 +25,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/mm.h>
+#include <linux/bitmap.h>
 #include <linux/init.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -1850,6 +1851,45 @@ static struct netconsole_target *find_cmdline_target(const char *name)
 	return ret;
 }
 
+/* The index of a console is a short, and printk chooses one itself when it is
+ * given a negative index, so this is how many targets can share a console
+ * name.
+ */
+#define MAX_CONSOLE_INDEXES		(SHRT_MAX + 1)
+
+static void console_indexes_in_use(struct list_head *targets, const char *name,
+				   unsigned long *in_use)
+{
+	struct netconsole_target *nt;
+
+	list_for_each_entry(nt, targets, list) {
+		if (!strcmp(nt->console.name, name))
+			__set_bit(nt->console.index, in_use);
+	}
+}
+
+/* A target is on target_list or on target_cleanup_list, unless
+ * process_resume_target() is resuming it under dynamic_netconsole_mutex, so
+ * the caller holds that mutex and the locks of both lists.
+ */
+static int netconsole_free_console_index(const char *name,
+					 unsigned long *in_use)
+{
+	unsigned long index;
+
+	lockdep_assert_held(&dynamic_netconsole_mutex);
+	lockdep_assert_held(&target_cleanup_list_lock);
+	lockdep_assert_held(&target_list_lock);
+
+	console_indexes_in_use(&target_list, name, in_use);
+	console_indexes_in_use(&target_cleanup_list, name, in_use);
+	index = find_first_zero_bit(in_use, MAX_CONSOLE_INDEXES);
+	if (index == MAX_CONSOLE_INDEXES)
+		return -ENOSPC;
+
+	return index;
+}
+
 /*
  * Group operations and type for netconsole_subsys.
  */
@@ -1858,7 +1898,9 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 						   const char *name)
 {
 	struct netconsole_target *nt;
+	unsigned long *in_use;
 	unsigned long flags;
+	int index;
 
 	/* Checking if a target by this name was created at boot time.  If so,
 	 * attach a configfs entry to that target.  This enables dynamic
@@ -1877,16 +1919,35 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	if (!nt)
 		return ERR_PTR(-ENOMEM);
 
+	in_use = bitmap_zalloc(MAX_CONSOLE_INDEXES, GFP_KERNEL);
+	if (!in_use) {
+		kfree(nt);
+		return ERR_PTR(-ENOMEM);
+	}
+
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
 	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
 		 name);
 
 	/* Adding, but it is disabled */
+	dynamic_netconsole_mutex_lock();
+	mutex_lock(&target_cleanup_list_lock);
 	spin_lock_irqsave(&target_list_lock, flags);
-	list_add(&nt->list, &target_list);
+	index = netconsole_free_console_index(nt->console.name, in_use);
+	if (index >= 0) {
+		nt->console.index = index;
+		list_add(&nt->list, &target_list);
+	}
 	spin_unlock_irqrestore(&target_list_lock, flags);
+	mutex_unlock(&target_cleanup_list_lock);
+	dynamic_netconsole_mutex_unlock();
+	bitmap_free(in_use);
+
+	if (index < 0) {
+		config_group_put(&nt->group);
+		return ERR_PTR(index);
+	}
 
 	return &nt->group;
 }
-- 
2.56.1

