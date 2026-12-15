Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363867;
	b=NigCHxQl9c1mGINHiQbDWwTGNZ6luPEb8cXTWUvWVBy+3Gky8Z3O2h79YsjusC5zDLPi
	 rCxVyL4ExuclSirm7G5LzQ5gJ1gW5X/UlhhtJl9X5vLGqsOow8D8JwsWNPLPVfPqoKkaZ
	 9edo9EV/9btF29Z2ERdCx8pOgR3gdfN7fEFlkwf5DerlYc1afUCTS4jtgRFUAkVzyhcv9
	 O9r4vkFenlfdgH8y/6wWvGNnWtWspsD8BDh+E7vOTw69dOiZbZOxty4s1vQiPvG/NoGY9
	 cbmBu/bUU2xl+ypHtR/acxoMPzNJ0urX1y7ZxJqQZsvHaNpVqirKP6MzTZ7gvQiEspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
	b=YKpf3vt6+3pDaHDNM03fugTj5EsjTvtAk0aYURVMQ4+FyOoS+JIrDCEEUiTluTudCwRl
	 prRgNuIrAWrhnkuhYTpvQL0K+xhWuAM4MebmQD99z9qyyPHGXgL3CcB2C9l5ta5u00cqs
	 w2PlnyVXJ/Bu2arCVJs/pEh3o/TzDaqGFUsv+JZ0OPPMdSyej14Z3izgz4cfLhw83GJYj
	 FQ7cKz8bLmktno3TLo+Wr/geJ/TjaugYg7nPTgpkVgwwIlCsHBqzIGXEPfFnebOLpqKNS
	 C1WPhS1UQv4Zsd7Psgi7AC/MBDH1Sctm57wGSXdlCuzCYLqnMhjJnfcyZcJUWB9X6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=W7H4Z77x;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04803606A6B2
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 19:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04803606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=W7H4Z77x
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so978021f8f.1
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 11:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363865; x=1797968665; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=W7H4Z77xXAHEFVdwFyQTeYrpUV8iXJxvQn8B5tjqQfHTAF2ldQtN/NIe0m5n8+iu8i
         Lqa4ZeKWRicPF0ZRWZF1/wz0hJVsDBKxuUAUozZChOUbzfkccpSfAd3BYqJxhQik5svi
         9kSoi9Gj8YZy4dsrmpuVuF78oPcIn8aAfkq6M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363865; x=1797968665;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WFY9LEp33QpiYfWQqBmogje7SzhEuMIImsBJAWpjrPk=;
        b=acUs1RemRA4zVYc0MNYtGYYwNY+X6iYPcIMYWnFdNMX//2akQSVNgz0THMRC7yzLZR
         fVQLQDPc6sI9e00XOPc5dOpDM3m/oW2kEgZ0MTUYdvZkcen45PEvY57pkcljI/nx4yuL
         YophGTC6GqwM/CUdI2cbjhbebLDF98+4aOe2rDisyBjOG2CQy7haa9dj8PpDlJzNGw21
         VtbvUWMr62KQsqCiXbckyw/W/8zJMALNTM40cng/rfqg1TROCW1XzjC68rQs7kavbCxK
         fJZJWBFuxfLfi0CmvgQCP5TIzW672hzqzIuPhXkiHUfyWZWJcVpdSTbtF+4Bf1FB+O/t
         wieA==
X-Forwarded-Encrypted: i=1; AL+hErF6DKr7MrBB81uC6DHxsqDS3a3zm/4BX5UfUg4ikZ62++Na/aoJYsSJTqoNyrw+j2783WhTDsU=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHX7/SiEb94xA4ODuJy7gTghkZb3svnar3CgLpUp+32nZ//MK9
	RQrQX672Z0nv+JNWBbyvmQucuRd5KM01eKgEihOn9CF16lrpI/zcLKY6E0x+PeQGfi4=
X-Gm-Gg: AZFdTZexUL6pDpqNkgixaTq50lIQKEGuDyVSKP5JjaDe1lC6N88KZlUQUTXjCnEESx6
	B5JY0hol34YoObVIf/BJYL1KwTj1FnBC4w7P0TVWMCwCV98Yu7dE+TK6UP5tjPF01vNWzRqVRdd
	ISOT9SkCZNdd5owIXKzPyydZbW5vpa3rEMNSVILZLdjrlwPQZYJFMpicIQ2zp4MWEWJInNR3dax
	Tc09lSjN/xZV7E7MqLCijTTpnqHg6O6pyZkBXR0sjoZ007PA68GVuHo1BsUVyxG3umBQOyD6Ply
	V+IN6G6w7KOSbeQNx1jWu6DDxQ1RH7Axi9MaV6bG/yLYQKb8FK/zEdlKuBSCV0n2pZH/sMlyf2O
	vZ4AKoZVTYzAC84JNePAWmwmJQLsAPhL1QcuA8GGb3/t7+LUrQSr2cXOxpW57Tu5r8jk80IsMa5
	8jfjdIuVgiVI0OI6/KWcvfrcrThLa0FEKL/8kSEEvQm1BpFwFxOUw9256ZEAdiZu4qVgIDovRRB
	43kXD4BPoLr2/0lji2dd9gnz+Tn84ozlZ5FpfsGmGQGDdTH4jSpjSUlMrS8BFuKUlkGSmaVlz/E
	iYzCND04lQDzYHkv8s6CD+I9PlWyjK7Ko9oGaFKZe9t//q0r0RctDSjr68E1+77WlFRullf6VLY
	oEcb90kIu1p9+7Dr8tBanHXZ1qZPNq4gJE1NOur08ZssAoIYqLlRyUB0SWjGyFfaEzVIKiPc/D/
	AYW6TdD4FvvNljmQF/UwIOKn6zHgbqplVne5HLwcWwCKGvFCQaEQvcZrGPa38GfxjlNnGDkO2OT
	ZZ5Ox38h6tRqWRoC6DzLJEprRbVsgSQr57eDRrBgZbhlQ==
X-Received: by 2002:a05:6000:612:b0:4ea:2b86:794 with SMTP id ffacd0b85a97d-4ea5e7a2820mr589405f8f.53.1797363865383;
        Tue, 15 Dec 2026 11:44:25 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm594030f8f.19.2026.12.15.11.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:24 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:22 +0000
Message-ID: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 2/4] netconsole: show the console of a target in
 configfs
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

The console of a target is called netcons_<index>. One needs to know the
index to find the target in /proc/consoles, or to set the loglevel of
its console once the per-console loglevel series [0] gives each console
a directory in /sys/class/console.

Let's a read-only console_name attribute to each target, which shows the
name as /proc/consoles does:

    # cat /sys/kernel/config/netconsole/target_beta/console_name
    netcons_1

The name is chosen when the target is created and stays the same for
as long as the target exists, so it can be read before the target is
enabled.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 54b70ff256c6..d208c6dd47d5 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -1011,6 +1011,13 @@ static ssize_t transmit_errors_show(struct config_item *item, char *buf)
 	return sysfs_emit(buf, "%llu\n", xmit_drop_count + enomem_count);
 }
 
+static ssize_t console_name_show(struct config_item *item, char *buf)
+{
+	struct console *con = &to_target(item)->console;
+
+	return sysfs_emit(buf, "%s%d\n", con->name, con->index);
+}
+
 static ssize_t ratelimit_interval_ms_show(struct config_item *item, char *buf)
 {
 	struct netconsole_target *nt = to_target(item);
@@ -1796,6 +1803,7 @@ CONFIGFS_ATTR(, release);
 CONFIGFS_ATTR_RO(, transmit_errors);
 CONFIGFS_ATTR(, ratelimit_interval_ms);
 CONFIGFS_ATTR(, ratelimit_burst);
+CONFIGFS_ATTR_RO(, console_name);
 
 static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_enabled,
@@ -1811,6 +1819,7 @@ static struct configfs_attribute *netconsole_target_attrs[] = {
 	&attr_transmit_errors,
 	&attr_ratelimit_interval_ms,
 	&attr_ratelimit_burst,
+	&attr_console_name,
 	NULL,
 };
 
-- 
2.56.1

